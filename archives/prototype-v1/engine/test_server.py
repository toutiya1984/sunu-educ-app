import unittest, json, os, threading, http.client
from unittest.mock import patch
from http.server import HTTPServer
from server import Handler, validate

class EngineTests(unittest.TestCase):
    def setUp(self):
        self.data = dict(query="سورة القدر", level="CE2", language="Arabe", type="Fiche pédagogique")
    def test_valid(self):
        self.assertEqual(validate(self.data), self.data)
    def test_invalid(self):
        for key, value in [("query"," "),("query","x"*2001),("level",""),("language",[]),("type","unknown")]:
            with self.subTest(key=key), self.assertRaises(ValueError):
                validate(dict(self.data, **{key:value}))
    def test_reference_consent(self):
        with self.assertRaises(ValueError):
            validate(dict(self.data, reference="Texte de référence"))
        self.assertEqual(validate(dict(self.data, reference="Texte", reference_consent=True))["reference_non_verifiee"],"Texte")
        with self.assertRaises(ValueError):
            validate(dict(self.data, reference="x"*4001, reference_consent=True))
    def test_universe(self):
        self.assertEqual(validate(dict(self.data, universe="Franco-arabe public", discipline="القرآن"))["universe"],"Franco-arabe public")
        with self.assertRaises(ValueError):
            validate(dict(self.data, universe="inconnu"))
    def test_local_document(self):
        from extraction import extract
        from retrieval import search
        body=extract("test.txt","سورة القدر\nLeçon de lecture".encode())
        self.assertTrue(search("القدر",[{"title":"test","source":"local","text":body}]))
        with self.assertRaises(ValueError):
            extract("test.exe",b"abc")
    def test_http(self):
        server = HTTPServer(("127.0.0.1",0), Handler)
        thread = threading.Thread(target=server.serve_forever, daemon=True)
        thread.start()
        def request(method,path,body=None,origin=None,token=None):
            c=http.client.HTTPConnection("127.0.0.1",server.server_port,timeout=5)
            headers={"Host":"127.0.0.1:8765","Content-Type":"application/json"}
            if origin: headers["Origin"]=origin
            if token: headers["Authorization"]="Bearer "+token
            try:
                c.request(method,path,body,headers)
                r=c.getresponse()
                return r.status,r.read()
            finally: c.close()
        try:
            with patch.dict(os.environ,{"SUNU_ENABLE_PAID_API":"no"}), patch("server.produce") as p:
                self.assertEqual(request("GET","/")[0],200)
                self.assertEqual(request("POST","/api/produce",json.dumps(self.data))[0],503)
                self.assertEqual(request("POST","/api/produce","{}", "https://example.org")[0],403)
                p.assert_not_called()
            with patch.dict(os.environ,{"SUNU_ENABLE_PAID_API":"no"}):
                import io, base64
                from docx import Document
                status,raw=request("POST","/api/export-word",json.dumps({"document":"سورة القدر","sources":["Référence de test"]}))
                self.assertEqual(status,200)
                self.assertIn("سورة القدر",[p.text for p in Document(io.BytesIO(raw)).paragraphs])
                status,raw=request("POST","/api/document-search",json.dumps({"filename":"test.txt","query":"القدر","file":base64.b64encode("سورة القدر".encode()).decode()}))
                self.assertEqual(status,200)
                self.assertTrue(json.loads(raw)["results"])
            with patch.dict(os.environ,{"SUNU_ENABLE_PAID_API":"yes","SUNU_LOCAL_ACCESS_TOKEN":"test-only"}), patch("server.produce",return_value={"document":"Test simulé","citations":[],"status":"draft"}) as p:
                self.assertEqual(request("POST","/api/produce","{}",token="test-only")[0],400)
                p.assert_not_called()
                status,raw=request("POST","/api/produce",json.dumps(self.data),"http://127.0.0.1:8765",token="test-only")
                self.assertEqual(status,200)
                self.assertEqual(json.loads(raw)["document"],"Test simulé")
                p.assert_called_once_with(self.data)
            with patch.dict(os.environ,{"SUNU_ENABLE_PAID_API":"yes","SUNU_LOCAL_ACCESS_TOKEN":"test-only"}), patch("server.produce",return_value={"document":"Test","citations":[]}) as p:
                self.assertEqual(request("POST","/api/produce",json.dumps(self.data))[0],401)
                self.assertEqual(request("POST","/api/produce",json.dumps(self.data),token="incorrect")[0],401)
                p.assert_not_called()
                self.assertEqual(request("POST","/api/produce",json.dumps(self.data),token="test-only")[0],200)
                p.assert_called_once()
        finally:
            server.shutdown()
            server.server_close()
            thread.join()
if __name__=="__main__":
    unittest.main()
