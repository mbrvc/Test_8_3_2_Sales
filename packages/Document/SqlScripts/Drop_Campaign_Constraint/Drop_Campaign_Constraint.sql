if (select Count(name) from sys.objects
where name ='DFFMXRZnmH83vZF7JeFhdLM6JrNY') > 0
ALTER TABLE "Document"
DROP CONSTRAINT "DFFMXRZnmH83vZF7JeFhdLM6JrNY";