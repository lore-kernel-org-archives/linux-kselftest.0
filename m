Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262637;
	b=TtDPWVB7zedmxPwLeTepJJwvHszJdXAllWSj8Ye7ViWiZfboOT7zn3pByW1XiE6Uant4
	 QS35wuQdRlo3f+p0/WkZU19/R3FHgPmkmyS+tcY3Qp8Rd5jr52rMVpZ1DJ3oG2Oi4saZl
	 HiSE1BLnKxqov5QSJTfriyyiTUQzqvuEOSd8DTw6jDrn1t2yFhiZnNYbrEZL6dD7W87gz
	 bSeJ1DCI4k+EDQZ7N+Mt5SZ85Fkp5b6S9i+7f3tcx0gfgRf54BK59sZTp23fEGkfJ14NP
	 GtuNSrKM8X+NIXQLh9dzgOEDXwlxmorKfMzoywyxl/DeBVyhuSuWabPgYVwOVZXzEkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dz2DcDKDg91khpYkgGfQnBO7ByTHyabTWnC904sVQKU=;
	b=y70yNM0lHJks7e59AT1HCDioB01EkPZApkzqa0y2she81uP2JAqifjjTNDfGcJ08rEhN
	 73npMRbH+eFCkP63quv42QyCePDRKuD1C2ESZeMLRSjFHVt6ggLSpKpRueYViJoHGRYsm
	 DArSQsyFgkaC7K9VoBfTn95IZ6B3JwU9Fk0t82nn5cyJnfVe9SbS3uXBoC6P1IgUnu2ZF
	 xixWDSIxFEusbD+MNVAGmNDEt8w9pFUvQAPCASMDA17oMp8W7qAvmWlhw7+OJBw2FXMvu
	 IJxg9LPnS8nKcrMrZvqu1FKaUxCkrtRpnlnLjxsmY+HWxRBAOz+d8uIwO21PzJTWPoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eh1Hgfu8;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC670606A31A
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 05:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC670606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eh1Hgfu8
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38abd922fc3so5980821eec.0
        for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 21:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262636; x=1798867436; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dz2DcDKDg91khpYkgGfQnBO7ByTHyabTWnC904sVQKU=;
        b=Eh1Hgfu8RlyqfiJYGB24P7Fec3UetOztNVqMypeKKpSHoMSyos+aYItsCAwZvWzlzL
         PkHLD/sARXqbh7DnK8e008OMWmGUcEw3mW4Com7Fxd3DUg0VXSu/VAW8dvRwr9cBUeKB
         UVbP/FeWAqimKXDAl2jVAt/67WisP9KB0HyBztr39pvOO6R253wXTAB4x6jqOaBbtzBm
         lNnpWIIHSwhyBIIsN3p715NtYkT2/RsNyHfaTY2tEkQVKwjAbbVg1PEPDBGRlUroRm2N
         Ky3WhZJm6sJ2Oaoio6ccaYqisPfeVV3YRnbOReONhCp4LjYDYXvWcxRiR1KCZ6bdXlrC
         YEsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262636; x=1798867436;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dz2DcDKDg91khpYkgGfQnBO7ByTHyabTWnC904sVQKU=;
        b=r2jcjhhkpTm4FQZbD/ywhi/FNzS59nORX6UHXD+ENCNOqe89bZVwXAxfHC8meEC/8u
         xLg7gY3HMgQsbAiKr8n0qKdveUjD1iYdTstzPz+B2441Km7XZPWosBPQwxinqfq6Emha
         MXNzIHJZrrjn1BsV0nGOx974+hnQ6I13ERCBYTNb1HNMx5h048U/8ymLJoPzOgTHWLbe
         PRBqw8LbaP9Zgb8GaSiDbian6zT45/Eqh6C2V/LFkxPZoODXYFKknEu8r3mqPR52GNOT
         jJpP7Dc3uH9D5V8dn8c7+koDpN2RIq7fVQcnKAQUrUZAcOZx/Awe5pABWYJKblth6OZw
         JWZg==
X-Gm-Message-State: AB4q+uE1oYcSyXujzxTfv8AcWk3Eu53Q5RVtdyC9Vq2hYjteloAUkKHj
	jWDbe57h1GRB7+uUn9yJhAq4txMsVh2exI6CvY9MHDzTxqLHuSP24xyBczEKZ8eDQvDLFw==
X-Gm-Gg: AZFdTZclEwE8XL/dxUboKFrjv0i7RcH2cODRfur/BM0VFGcAWtqlv5jK5YXZgXGq6KO
	ckSjSWGM8IzudfjmpslqHVMpMTYaEo/VweZJCnOalchk5dWH9vUGfTKO0yGOdatFjjmGjIRIYK4
	YjywmgvulPSfdS0eL9cHwFuSv2193sMeXlUY3xzy3R+9mW6zpkUHV/4fRufSPoL3D/DfXTaO6HZ
	UvzLgw2/ICxFiOiOqV10+FejK1NcB/rjpHG+jNcAZZC7NgL80liEHtNwk2CAaMGvKupkRj+UJpg
	Gnkdfd4ly5WoWwNi5ryUg5D2qpmN62qQUyY7n2DW43pes+VCS0+1MCJ22SqRVG50Vj1+YXR0LlO
	sBLiqVUKysUCeD1zj54uZw3+Ygt2rS+hUrtXwKhN/DBNyMfPwLgPejDBT8CKdryus4SIzkI7Wkf
	+pntmX+gYKf9zAGSOzIPJX17DvnAOctTd7Vl8CE6I5gOIwiGj+3/3pglVEW5cHKsy81Uoo7bFxU
	Y1AtyYoqXYLmEG77UgnE82T3kODGyotjqkGKIMCoJTFBlJcDISWxZnfNEQRNQPf+f9bZSsfHpVZ
	rVG9tRpExbAV9gwngeGMeQVEwSgYtNWXIXpEVbQaQy5M5huPDyC/bIavYa/USZfhAzrjhfhtImD
	U1/t98oDR3HA=
X-Received: by 2002:a05:693c:41cb:20b0:38d:2963:b845 with SMTP id 5a478bee46e88-38d2963bdafmr4850755eec.31.1798262635926;
        Fri, 25 Dec 2026 21:23:55 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm53643896c88.2.2026.12.25.21.23.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:23:55 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: linux-kselftest@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	shuah@kernel.org,
	miklos@szeredi.hu,
	amir73il@gmail.com
Cc: josef@bacik.io
Subject: [PATCH] selftests/ovl: test readdir on an idmapped overlay
Date: Sat, 26 Dec 2026 05:23:52 +0000
Message-ID: <20261226052352.212691-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Reading a directory does not require search permission.  On an
idmapped overlay, however, readdir could silently omit a copied-up
file from a merged directory.  The internal lookup to get the inode
number checked search permission using the reader's mount idmap and
failed when the directory owner was unmapped.

Copy up a file before applying the idmap, then check that readdir
lists it even though the reader cannot search the directory.

Made with an AI coding assistant, reviewed by the submitter.

Link: https://lore.kernel.org/r/20261217-b4-ovl-fixes-v1-3-96b0ddbee4fc@bacik.io
Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Tested idmapped_mounts on x86-64 under QEMU:

  mainline (19ccdec18fd3):             8/9 passed
  mainline + 99034f3aaca5 alone:       9/9 passed
  linux-next (742bc5bf1c12):           9/9 passed

Only idmapped_overlay.readdir failed on mainline.  The kernel logged:
  overlayfs: failed to look up (file) for ino (-13)

 .../filesystems/overlayfs/idmapped_mounts.c   | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c b/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c
index bff3bc474..e0b9301fa 100644
--- a/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c
+++ b/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 #define _GNU_SOURCE
 
+#include <dirent.h>
 #include <fcntl.h>
 #include <limits.h>
 #include <sched.h>
@@ -283,6 +284,52 @@ TEST_F(idmapped_overlay, getattr)
 	EXPECT_EQ(close(ovl), 0);
 }
 
+TEST_F(idmapped_overlay, readdir)
+{
+	char path[PATH_MAX];
+	struct dirent *de;
+	bool found = false;
+	DIR *dir;
+	int ovl;
+
+	if (!ovl_supported())
+		SKIP(return, "overlayfs not supported");
+
+	/*
+	 * Leave the upper directory owner outside the idmap so the reader
+	 * can read the directory but cannot search it.
+	 */
+	snprintf(path, sizeof(path), "%s/u", self->base);
+	ASSERT_EQ(chown(path, 0, 0), 0);
+	ASSERT_EQ(chmod(path, 0744), 0);
+	snprintf(path, sizeof(path), "%s/l/file", self->base);
+	ASSERT_EQ(mknod(path, S_IFREG | 0644, 0), 0);
+
+	ovl = ovl_mount(self->base, false);
+	ASSERT_GE(ovl, 0);
+	/*
+	 * Change the mode while we can still look up the file.  Copy-up
+	 * makes the directory impure, so readdir looks up the copied-up
+	 * file to get its inode number.
+	 */
+	ASSERT_EQ(fchmodat(ovl, "file", 0600, 0), 0);
+	ASSERT_EQ(ovl_idmap(ovl), 0);
+
+	/* Reopen the mount fd, as even looking up "." needs search permission. */
+	snprintf(path, sizeof(path), "/proc/self/fd/%d", ovl);
+	dir = opendir(path);
+	ASSERT_NE(dir, NULL);
+	errno = 0;
+	while ((de = readdir(dir))) {
+		if (!strcmp(de->d_name, "file"))
+			found = true;
+	}
+	EXPECT_EQ(errno, 0);
+	EXPECT_TRUE(found);
+	EXPECT_EQ(closedir(dir), 0);
+	EXPECT_EQ(close(ovl), 0);
+}
+
 /*
  * Every creation path initializes the new owner through the mount idmap:
  * created as caller id ID_NS, stored on the upper layer as overlay-final
-- 
2.47.3

