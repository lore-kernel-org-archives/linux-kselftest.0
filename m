Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955331;
	b=K2ChpIsc9xbQusYh9taVIVvLuOplklu4TQd42QLlkllpld8aS07i2wSOpdw233lh/H90
	 BwgXouKJ1D+D+m3zeMFX+8NoEhl0i+dyIEKwFwv2aYsQqDJU4koZDHdT/oUZwGdz2vFCO
	 msUXpdtaDgv+G6A/WPBvNwoxTHYOv21ZhCY9SHYaTDuNFYDDb2bPiv1EhkO0pSET/bEbh
	 ZGr9kPkflA/5tlGBvPd+yxSgmx2mqp29OjxLG95lqUl1WG1vh7ogcpKcLVnnQD8oMl9sz
	 DBJn9iY+ZpBiJGrJv3h6uBEvNVJ/C/L2HI5iNsh9ni8WQAkWv2/dYAEk1EwzWLvDZ4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6oSFC14z0LVoXOEvgbfPmZeBintHHS6sm6IYq89EzZc=;
	b=arKxsYn40SjjOyp/KsPfCdzHAxzDTx0pyoM+Vy2ehokPvhHOcH2Mn1ZUUANOZ++TXzas
	 VLeVX7teHNYBT9QC5NvXTIFZ6E1Usk+BSOfWgmjzVYq6mWdIhWdboeCwTre+PHcoMCmSG
	 fZ9XNel01j8hI2WOwH8ZTuwlfg+sByxK7oVQhYbHYSE0zVU8cpm3b9OQNyLspIaIwmT5l
	 sYS40wXu41i/tClZNWav9aSy/hz4OTyk5Y/utVBsFfOmzWRalt9wiX2eKV39K3LewAMlS
	 uRGskw9ZAxfthyBBhYkeUWI7YU6PF8JGeE5YCWOyB0o+VjI0T7wrnJ+nDEqeOrJDSaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x1yxshh0;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4940C606A31A
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 16:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4940C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x1yxshh0
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so511077f8f.2
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 08:02:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955329; x=1798560129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6oSFC14z0LVoXOEvgbfPmZeBintHHS6sm6IYq89EzZc=;
        b=x1yxshh08ZzQh1BVHm+KM2BLVF13Pxwf6Yrnle01/2wQ97ypX+wqKd23UdZF+bRmLt
         nrM01ISu0eJpxb7ZzeYEsPUQ48ixmn4Lbek5dLreZMpU5vvmlIv4LsTkOvd5hPjh3Cwu
         8+AkebWKnGrBD7V6F3IVBSdrQPq2F2N164we6hnaNikfb3msdNHGND3vy2f1YwKRaYp0
         JkiUR5GA4Z00mj1egxwpZbTgjC2q04/i4ecmmCg0O0G6poKRzlpdy3jkNCMBIvDe1fEA
         w+EebYy8hcNqaprJujk9CP9AdA8W8ojH6EDWBYm7p9/CuLYUMU9pVo2f542ARXZMYBD3
         Py8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955329; x=1798560129;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6oSFC14z0LVoXOEvgbfPmZeBintHHS6sm6IYq89EzZc=;
        b=T+92h+nghsQL+WwHRzgYpnpK8mpRYm0ue3StNksrHcIO1J/9izCYBtADXXOzm2rwaY
         VOjppxryEQ+0yvxUKn/Aapiw3x2cc+61ETAQG46EVix/FRNwec9NoHuvPofgdnoEw3Iy
         u5WGr0929H+p01ecLWyT+QY7iPkjpTu2JcdxnDHSYhSUryhQbFAK0H5REdiPjOjQe57v
         +E65fd6QPWdGoh/VtYEfbnHXdjtNOX0odkFg+kQLtpFsoe3kYkw2ugQ+yAl56hQwFaor
         ZjIiTtya/G0HFyoLsGeYDTm//lZZRMCbBtOALiNonfmCc6I8iL74e+47PO9HuANiGKrg
         Qi+w==
X-Forwarded-Encrypted: i=1; AL+hErEEgT3TuY9HSbXXfHl1wFSbyDGjXU1wdf/4AGlPyuoLUhSkkXBrpcXdgG2rFxb4P/LhwTUDoucqucE35YSzvpk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/DgfKtijsKvd8JklkObPoTygWsFVEzZo0OefFyTaakhthg3cx
	6aFjJXeDI6hv2AQBFdGCBC2MNAImxirFpVP3RctY2Po/TrUXArMSVy4Ga78mzwfK99g=
X-Gm-Gg: AZFdTZf4frua6FlgSLDb7lZtNJv2brCDJ5HbpxrI5PHSsJ99+uwo0DQANe+jP3F8dhE
	isjCiT5/qNfMgTpX+dx77Gz7lnNs97aKXFZUuOIuZr+xi4LihFLTmhQA+/K78lWnbbUdEWLrFB2
	xIDqVsJxnhV14mAep3uDYwVHypPc483x5V6Qvq+jcIgcQUYQS0FxqyIVTp4ayMTcKtGGi3Cmi+U
	DX99e5x9bSaOenOGH5eP4/VFA7rUJIeaWkBy58vuj7RSwiv8j+Lll9DSYADqw24cQR8TBaMGFK4
	tG5AKwYqWDaYgT73CtknBzrfojGrLL6H93+eJI3OGFhE4PZYLWKfhYOUTHm/Z3pRe0rE2iXigC+
	m5S5d4965aG6AzOCLMObVTnl9SEnforEdpnIpHbOp2tIX7iqLzB6GOu1be+YdUufGkmxWjhK9Iy
	sGUYNhTZ0TjmG1u7Qpg1mUv53fUDNarXfKpoW4BMWl9d6qFwouFDDiLfth2FVB+3VQcvwtJEmFe
	oP1gWr0t7kDDEts/9QV2NHRGAKcnCnLNw8NaJtjDzF+Kcs8kcYXOXcIfqEK5RwZSTrPl/r67Nb6
	DZfLw1KYgXXANBPGsaCpQKWHFUJeN6cXUTjx/2ikDmZiwK1dLns+6h7Q6aB8GpjKcwK65qqoF1O
	yIxb3flsTw/Zu7DSDyYgM58K5JhIp6xA2jVzqmXqdWKhMcZBDiwKAWQ==
X-Received: by 2002:a05:6000:45ca:b0:4a4:c39a:1d51 with SMTP id ffacd0b85a97d-4effe8b8f17mr3639573f8f.44.1797955328419;
        Tue, 22 Dec 2026 08:02:08 -0800 (PST)
Received: from lorenzcoder.home (217-149-165-214.nat.highway.telekom.at. [217.149.165.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a31dsm24994878f8f.29.2026.12.22.08.02.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:02:07 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>,
	Shuah Khan <shuah@kernel.org>
Cc: fuse-devel@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] selftests/filesystems/fuse: fix potential memory leak on realloc() failure
Date: Tue, 22 Dec 2026 17:01:54 +0100
Message-ID: <20261222160154.66330-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Assign the return value of realloc() to a temporary pointer first

in test_write() and test_truncate(). If realloc() fails, free the

existing content buffer and reset content_size before returning

-ENOMEM instead of leaking the original allocation.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 .../selftests/filesystems/fuse/fuse_mnt.c     | 27 +++++++++++++++----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/filesystems/fuse/fuse_mnt.c b/tools/testing/selftests/filesystems/fuse/fuse_mnt.c
index 5d335fa5cf..52ce933d54 100644
--- a/tools/testing/selftests/filesystems/fuse/fuse_mnt.c
+++ b/tools/testing/selftests/filesystems/fuse/fuse_mnt.c
@@ -87,6 +87,7 @@ static int test_write(const char *path, const char *buf, size_t size,
 		      off_t offset, struct fuse_file_info *fi)
 {
 	size_t new_size;
+	char *tmp;
 
 	if (strcmp(path, test_path) != 0)
 		return -ENOENT;
@@ -96,10 +97,17 @@ static int test_write(const char *path, const char *buf, size_t size,
 
 	new_size = MAX(offset + size, content_size);
 
-	if (new_size > content_size)
-		content = realloc(content, new_size);
-
-	content_size = new_size;
+	if (new_size > content_size) {
+		tmp = realloc(content, new_size);
+		if (!tmp) {
+			free(content);
+			content = NULL;
+			content_size = 0;
+			return -ENOMEM;
+		}
+		content = tmp;
+		content_size = new_size;
+}
 
 	if (!content)
 		return -ENOMEM;
@@ -112,6 +120,8 @@ static int test_write(const char *path, const char *buf, size_t size,
 static int test_truncate(const char *path, off_t size,
 			 struct fuse_file_info *fi)
 {
+	char *tmp;
+
 	if (strcmp(path, test_path) != 0)
 		return -ENOENT;
 
@@ -122,8 +132,15 @@ static int test_truncate(const char *path, off_t size,
 		return 0;
 	}
 
-	content = realloc(content, size);
+	tmp = realloc(content, size);
 
+	if (!tmp) {
+		free(content);
+		content = NULL;
+		content_size = 0;
+		return -ENOMEM;
+	}
+	content = tmp;
 	if (!content)
 		return -ENOMEM;
 
-- 
2.53.0

