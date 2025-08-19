CREATE DATABASE [cosme_brand_pv]
CONTAINMENT = NONE
ON  PRIMARY
( NAME = N'cosme_brand_pv', FILENAME = N'D:\rdsdbdata\DATA\cosme_brand_pv.mdf' , SIZE = 10MB , MAXSIZE = UNLIMITED, FILEGROWTH = 5MB)
LOG ON
( NAME = N'cosme_brand_pv_log', FILENAME = N'D:\rdsdbdata\DATA\cosme_brand_pv_log.ldf' , SIZE = 5MB , MAXSIZE = UNLIMITED, FILEGROWTH = 5MB)
COLLATE Japanese_XJIS_140_CI_AS_UTF8
WITH COMPATIBILITY_LEVEL = 100;
GO