Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227891;
	b=QYuUIQaMkhDaMf3VX+oL3gnm9aEZU1mHbeUnR8F/OTjfJWoHmaQ781gs4kiKeUydSTV+
	 ZFl3/6cRiOcgE8B6dK8BVzi39W3rt8febOkGnJgutHEFlKjzGCy2y8K1+i7JdBGU1/l2S
	 nboxiKUVzTGihjKj2cLGUvpLGHXPDtsEKnbFGWwc/96d6GbOZqMILUaUZSc/2pRKVWpFz
	 lL6krbf5JOf7xMD/ZcL0bIzB6uM0y/38LaCSH7nqMn30Synzd6j2M2dSEvQ7Anx0bPkIQ
	 I4e6vSpRGwesjDllsUa1Dp0guqaiGtJ7YX2olN2TA6VTdLRRbAt+AAdMLiSkpA9nY+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227891;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ppbJ+S/6LtxWfn3mvvXeUMSchEPtcGg20oGoLfhC/Kg=;
	b=vWCQudXayKmVpea2YKUMskNrBZ8+II9+QXRZKOHEd+/LBwu5EpYwbAp/G/2zJ95fJ5TX
	 +iFiQSvK3BP1PD+USdP0I3ufw30p6aBdkJWZdUZ8UbKnoPZrYNDa9NXY3mo/fIGBTkZzl
	 5U9zdpq4+Qogu3mlMgm4f2V4iHll2RrT5CBh3/rh9PiF+iH8mMKuYjLzqxDRgHD7eBkxA
	 TFG617DqvSJZ5uuSK2RaX0pQfk0kpvYmBl5/DUCwz8BHpgW/CUhfhtAA5dRN1GKHi2n4X
	 Ohc35hrfooGkvFn0ost/mWupbORrAZ+lIpe01lO1FKOChDUSyrMmcnNUhhicVrtSBuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=X9cGIqc8;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE126606A32E
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 05:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE126606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=X9cGIqc8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=pp
	bJ+S/6LtxWfn3mvvXeUMSchEPtcGg20oGoLfhC/Kg=; b=X9cGIqc8YdOBrAd4qQ
	qNUb4LzC3Oy9MpotaODexpBkI3MpqkZHXp52WVErDeBUDNXnj3zBb/Po/A4PMMJk
	DKw4a1mTxSnEDQRKSrYpE0WmPRNIcNccdHdiRUTZ/Y2eqp+4++wotusu5OW3JHsH
	H9S+hmPGGRyP1mFhg9TK/Wh5U=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wB376JhhR9ro685OQ--.24678S4;
	Mon, 14 Dec 2026 13:57:55 +0800 (CST)
From: shaos <shawnq1@163.com>
To: shuah@kernel.org
Cc: brauner@kernel.org,
	jack@suse.cz,
	djwong@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v2 2/2] selftests/xattr: cover replacement at sockfs limits
Date: Mon, 14 Dec 2026 05:57:53 +0000
Message-Id: <20261214055753.835121-3-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214055753.835121-1-shawnq1@163.com>
References: <20261214055753.835121-1-shawnq1@163.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wB376JhhR9ro685OQ--.24678S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFy5Xr43Gw4rury3Ar15CFg_yoW5Ww17p3
	93AwnYyr1rKF1fK3sIkaykXa1furnYyr97Wr93Ww4UAF1UGr92grW3Kr15Kr17Xr4jvws0
	9rsIgFyDGa13ta7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jmD7sUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8gMcKmsfhWNnHgAA3s

From: Shawn Shao <shawnq1@163.com>

Replacing an existing sockfs xattr at the count limit or aggregate size
limit should succeed when the resulting values remain within those
limits. Exercise count-preserving replacements and shrinking and growing
a value at the size boundary. Keep the over-limit insertion checks to
verify that new attributes are still rejected.

Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v2:
- Split the regression tests from the xattr limit accounting change.

Tested: make -C tools/testing/selftests/filesystems/xattr

 .../filesystems/xattr/xattr_sockfs_test.c     | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/tools/testing/selftests/filesystems/xattr/xattr_sockfs_test.c b/tools/testing/selftests/filesystems/xattr/xattr_sockfs_test.c
index b4824b01a86df..99bb561ccafbd 100644
--- a/tools/testing/selftests/filesystems/xattr/xattr_sockfs_test.c
+++ b/tools/testing/selftests/filesystems/xattr/xattr_sockfs_test.c
@@ -232,6 +232,7 @@ TEST_F(xattr_sockfs, buffer_too_small)
 TEST_F(xattr_sockfs, max_nr_xattrs)
 {
 	char name[32];
+	char value[16];
 	int i, ret;
 
 	for (i = 0; i < SIMPLE_XATTR_MAX_NR; i++) {
@@ -249,6 +250,29 @@ TEST_F(xattr_sockfs, max_nr_xattrs)
 		TH_LOG("Expected ENOSPC for xattr %d, got %s",
 		       SIMPLE_XATTR_MAX_NR + 1, strerror(errno));
 	}
+
+	ret = fsetxattr(self->sockfd, "user.test000", "replacement",
+			strlen("replacement"), 0);
+	ASSERT_EQ(ret, 0) {
+		TH_LOG("replacement at xattr count limit failed: %s",
+		       strerror(errno));
+	}
+
+	ret = fsetxattr(self->sockfd, "user.test000", "replaced",
+			strlen("replaced"), XATTR_REPLACE);
+	ASSERT_EQ(ret, 0) {
+		TH_LOG("XATTR_REPLACE at xattr count limit failed: %s",
+		       strerror(errno));
+	}
+
+	ret = fgetxattr(self->sockfd, "user.test000", value, sizeof(value));
+	ASSERT_EQ(ret, (int)strlen("replaced"));
+	value[ret] = '\0';
+	ASSERT_STREQ(value, "replaced");
+
+	ret = fsetxattr(self->sockfd, "user.overflow", "v", 1, 0);
+	ASSERT_EQ(ret, -1);
+	ASSERT_EQ(errno, ENOSPC);
 }
 
 /*
@@ -286,6 +310,26 @@ TEST_F(xattr_sockfs, max_xattr_size)
 		TH_LOG("Expected ENOSPC when exceeding size limit, got %s",
 		       strerror(errno));
 	}
+
+	ret = fsetxattr(self->sockfd, "user.big1", "B", 1, 0);
+	ASSERT_EQ(ret, 0) {
+		TH_LOG("shrinking an xattr at the size limit failed: %s",
+		       strerror(errno));
+	}
+
+	value = malloc(XATTR_SIZE_MAX);
+	ASSERT_NE(value, NULL);
+	memset(value, 'C', XATTR_SIZE_MAX);
+	ret = fsetxattr(self->sockfd, "user.big1", value, XATTR_SIZE_MAX,
+			XATTR_REPLACE);
+	free(value);
+	ASSERT_EQ(ret, 0) {
+		TH_LOG("growing an xattr to the size limit failed: %s",
+		       strerror(errno));
+	}
+
+	ret = fgetxattr(self->sockfd, "user.big1", NULL, 0);
+	ASSERT_EQ(ret, XATTR_SIZE_MAX);
 }
 
 /*
-- 
2.34.1

