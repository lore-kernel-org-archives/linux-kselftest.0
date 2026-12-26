Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798260987;
	b=PPUMH+jTBnw08IAqIgruVBmkPCBf3VREBpMdnH/rO1HxMwYa9mTI+vxNwx9783z5aUhr
	 q+pizP+j7J6+k6/s8rckXQK2BF2F7ZFeQFHW2PqrZNthVe+S4LcK9utC7O44fZ0lFORCy
	 J3HGbvJgOtDs6Y+y/i+Cd2Vi6zw2pxTPCzPKBV9PJfPA8GSDITEdPSVAOC0CI7wf/Q1++
	 Zgd6juWbGKd8engYovgugGmGtlDUCKmaMyfEm3sdSgUuS1Aep25R+kUUEf9Vbf8Nnc7A6
	 zKF7dhK+9stFkDXes6JkBCtCPh+sxdEs3LoxNT5gemS+gi5f69HPa7WrjJkWHZkkzmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798260987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gkEE5NjjZs1T2AkN/IiARpqHkEEIghFG65plUIhxNUY=;
	b=U+hlnm9SyDEmTKry4RoGGM7rQYtGR3gUh4rqDg4rfB33pmmq7D/0P9McrNeIccBBbm5z
	 GdSz3niKz3ZslE5Mokl6x4BT2qFZLixpGXDzqQhAuOluoXMggvTC/Hf+bMq0DQkGiQASF
	 PsE4NXFAl/juZ3hM+n/Sl2GMcOu+CNZrJ0x7ZUFXhyahutgSnxjkI5b1vQ2UF7xtgrUVn
	 sbQDRJh1Gejegq33fS3YGynA1Um1X7tmmi8vssfCt21NM1prlciJLFYL+o761kxnAVApu
	 msJMkEXz7eTIjrGjyqzqCkY3OelY3tdBavmu+IaQjdGXI7R/4kzy2t4I20vdw07XYUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4inhX0H;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23502606A324
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 04:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23502606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4inhX0H
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1aefd1bf74aso3686322c88.1
        for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 20:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798260986; x=1798865786; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gkEE5NjjZs1T2AkN/IiARpqHkEEIghFG65plUIhxNUY=;
        b=v4inhX0H/sMH+Z3MmstmfkowXZGlS6QwPK3rEdBA3r7wpwlYoWVyfZC7Pwp4TVyvYo
         wlLuFH9QN9jtMVaobP9+br2Eqg3oVcJPh4SDFGtYsDxm/sZJO79wTr1nDcutdgsp7XJ7
         ASZka/Y7scHgU0T5sml8eM4w5ZTHqzpmxR/TFeewH+sOrYaZdL5uyVGou7v9et6Ap4im
         ELDehzSjVd+dKzcK1mfZKG0KokhGhLNUSkFvjVxbI3H721vqL3ZNkK1BMhmzvynmb5c8
         L+4sw27OdJaJvbjvtsGuqZCTgCP5f4OOneB61mzBJDhafKoY1wb7UorrXFfrucpW8Ztb
         FjBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798260986; x=1798865786;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gkEE5NjjZs1T2AkN/IiARpqHkEEIghFG65plUIhxNUY=;
        b=IgZC3iGwyDYlpqzv+Kmvl16oIonbM7RpSwzGb1JXs8r930tifkCTlEk5Gs3pO3yqLo
         4Zs5ralGWiEhgG3GFB/BW1/Ub8tGVJQsYLcBxloT8EiWn2HcGmtKjoLC/1cxEgm/t44w
         blI/CWY58PzFsKnYcDyaVrx1jw3zw0YevF82vCZ7iVVkn5Xmu3RcpVLiLCfkaJEp+dT/
         vfhrX8jmyy4DxsvzgYtCGBUU9ECB4kYRLZ98wit3QqLknDmxzxhPTnSUAB1o+Ori7SA9
         j6VJi2ynnXGzt13l7qpTAd+XCgpNn6MCuwO/p421GfWPCph14jgBICkzJ7qL+AaAj/T/
         VzxA==
X-Gm-Message-State: AB4q+uHT4OJpcAbmRXkozKMJm4pLfC9/NNOvbiuxdtttAPq2TS10yLZE
	1IQJtmO5TCn0/qrP2QGCV/1e+WwiyGHHAXcXSOb92XL6z4kt7Qt3/wsD9GB4zsi4Gy7O2g==
X-Gm-Gg: AZFdTZfsptLiXmiosv1eDm4fHelrUmwPa/X95u3qGuEK0POfSN4YIDMts2hODq9qySJ
	s0QGHTec2N8lKCeFMQR3NLkWjdujzKdOf8yomu6swxdS3y8qMF07CwbrWRdggnIDaG9hVIubXgM
	Sj3yO9XQCu5ryvl2hAq4vU/nduTgFH1mqdJrvyEjwasZt4bpk8qb3ioQ19yNe2QpzprVPwrqAIs
	sZBVQNf3xb4AY8w/FrzUnRKk7X/IFddjijnqNlRbLDSKC7BHlp5EKYXfgfyGIU/0TErZ+flshrS
	s9tW2AMZndB23xun9wSPTe8c8SXtbu171EIenrITztMlreYhRfn5WLDdQrw9oII3433a4UDLDKw
	9cfoCFV6Y/ooarC70tELN60s50tuA2Ld4+FkQmPBVCts8qyDRA14JG9wqN02nJPaeqPA+mc5/sa
	Q0LBunQVEATbAm7RqYtXzCB2kfSvS1XIX7EDjFi9XJHRAIjnRRI7HGHs4MbuabLUbnByXKtFd8d
	LEiSMXEBrGUdAg5Fu5Jw19lAJnUYjF1N9nuf8ub4tXrzMlq/e4KTdAoXr0O65ucYWHN3i805WL5
	azQeNpSV0x2ELw4e5oH1U1uNmQXuPqqdch7myqUEgakiqm++otjcCyiOCNWIOO7pbp64aDZr/4w
	VQPmCd2JoW7Y=
X-Received: by 2002:a05:701a:cc17:20b0:1b6:161f:b010 with SMTP id a92af1059eb24-1c8b7525622mr14879206c88.12.1798260986010;
        Fri, 25 Dec 2026 20:56:26 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm63681904c88.1.2026.12.25.20.56.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 20:56:25 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: linux-kselftest@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	shuah@kernel.org,
	miklos@szeredi.hu,
	amir73il@gmail.com
Cc: brauner@kernel.org
Subject: [PATCH] selftests/ovl: reopen a file handle across idmapped mounts
Date: Sat, 26 Dec 2026 04:56:22 +0000
Message-ID: <20261226045622.122904-1-xqjun0315@gmail.com>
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

The lookup in name_to_handle_at() can leave a cached overlay dentry
for open_by_handle_at() to find. In that case the test never exercises
ovl_obtain_alias().

Unmount the overlay after the first open and mount it again with the
same layers and idmapping. Reopen the original handle before looking
up the file by name and check that the uid and gid are still mapped
correctly.

Made with an AI coding assistant, reviewed by the submitter.

Link: https://lore.kernel.org/r/CAOQ4uxjPmHrfkHx55dDcFTkfoCD3s=AvBjg2b-4hOCd26g-bjQ@mail.gmail.com
Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
All eight idmapped_mounts tests passed on x86-64 under QEMU on mainline
(19ccdec18fd3) and linux-next (742bc5bf1c12).

On mainline, a QEMU execution trace showed the first open taking the
d_find_any_alias() path and the second reaching d_obtain_alias() via
the inlined ovl_obtain_alias().

 .../filesystems/overlayfs/idmapped_mounts.c   | 53 ++++++++++---------
 1 file changed, 29 insertions(+), 24 deletions(-)

diff --git a/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c b/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c
index bff3bc474..3dcae5c2f 100644
--- a/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c
+++ b/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c
@@ -7,4 +7,5 @@
 #include <stdio.h>
 #include <unistd.h>
+#include <sys/mount.h>
 #include <sys/stat.h>
 #include <sys/syscall.h>
@@ -469,32 +470,36 @@ TEST_F(idmapped_overlay, nfs_export_handles)
 	ASSERT_EQ(chown(path, ID_HOST + 7, ID_HOST + 7), 0);
 
-	/* nfs_export=on gives decodable overlay file handles. */
-	ovl = ovl_mount(self->base, true);
-	if (ovl < 0)
-		SKIP(return, "overlayfs nfs_export not supported");
-	ASSERT_EQ(ovl_idmap(ovl), 0);
-
-	/* Attach the idmapped mount so handles can be resolved against it. */
 	snprintf(mnt, sizeof(mnt), "%s/mnt", self->base);
 	ASSERT_EQ(mkdir(mnt, 0755), 0);
-	ASSERT_EQ(sys_move_mount(ovl, "", AT_FDCWD, mnt,
-				 MOVE_MOUNT_F_EMPTY_PATH), 0);
-
 	snprintf(path, sizeof(path), "%s/file", mnt);
-	fh->handle_bytes = MAX_HANDLE_SZ;
-	ASSERT_EQ(name_to_handle_at(AT_FDCWD, path, fh, &mount_id, 0), 0);
-
-	mfd = open(mnt, O_RDONLY | O_DIRECTORY);
-	ASSERT_GE(mfd, 0);
-	fd = open_by_handle_at(mfd, fh, O_RDONLY);
-	EXPECT_EQ(close(mfd), 0);
-	ASSERT_GE(fd, 0);
 
-	ASSERT_EQ(fstat(fd, &st), 0);
-	EXPECT_EQ(st.st_uid, ID_NS + 7);
-	EXPECT_EQ(st.st_gid, ID_NS + 7);
-
-	EXPECT_EQ(close(fd), 0);
-	EXPECT_EQ(close(ovl), 0);
+	/* On the second mount, decode the handle without a cached alias. */
+	for (int i = 0; i < 2; i++) {
+		ovl = ovl_mount(self->base, true);
+		if (!i && ovl < 0)
+			SKIP(return, "overlayfs nfs_export not supported");
+		ASSERT_GE(ovl, 0);
+		ASSERT_EQ(ovl_idmap(ovl), 0);
+		ASSERT_EQ(sys_move_mount(ovl, "", AT_FDCWD, mnt,
+					 MOVE_MOUNT_F_EMPTY_PATH), 0);
+		ASSERT_EQ(close(ovl), 0);
+
+		if (!i) {
+			fh->handle_bytes = MAX_HANDLE_SZ;
+			ASSERT_EQ(name_to_handle_at(AT_FDCWD, path, fh,
+						    &mount_id, 0), 0);
+		}
+
+		mfd = open(mnt, O_RDONLY | O_DIRECTORY);
+		ASSERT_GE(mfd, 0);
+		fd = open_by_handle_at(mfd, fh, O_RDONLY);
+		EXPECT_EQ(close(mfd), 0);
+		ASSERT_GE(fd, 0);
+		ASSERT_EQ(fstat(fd, &st), 0);
+		EXPECT_EQ(st.st_uid, ID_NS + 7);
+		EXPECT_EQ(st.st_gid, ID_NS + 7);
+		EXPECT_EQ(close(fd), 0);
+		ASSERT_EQ(umount(mnt), 0);
+	}
 }
 
-- 
2.47.3

