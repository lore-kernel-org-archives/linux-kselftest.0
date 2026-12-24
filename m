Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114907;
	b=J839Or06sduFb3TQvKgrNPf73oJdkgw7pEbLwFXz0KHW015K7Sh5Ir2W+4nFKygzSRtl
	 48NxHmDLgH11GtgI1x9gPHLSgbqoY0gDhXKyFIYR8YFEieYrRTGU+++CVwLSiACpMyt8r
	 axJIejPuA7xHb/+8BI9rsVP3VC6PHtv45Hxlue1xgNcAtZIB/h0uG5SM5js2TT1BGc87m
	 eHinpTcF0bFTaLgVBuirUgMVb6nX5Q292avrJ9KNf/rzWaV714HPT/2SDfHwu/pn93MNN
	 SNn+AsD0neKS4MB8+TPjBV228GYtgPLZLVMyeGqofwfhm2/YSmI0RvT7B7gCIBU67dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=sRVXByB+onutpz53JdBqQgGdsCHQNm6Ki+DsA1VJVWs=;
	b=y9Ow8h2JUb2U1/hwdrJpopEmkxFTpIYULTQPSLXIg2IeUJRicPhgmP1PiSVMxy0etvum
	 6m3RhLeWrOg/TThpmhYXL3VqUEsNyCsZiKOs4tQ9VP11TCCOyPRTvKQKthvMii7S0qVkt
	 xjLQsVrSt5OtBcyq3NG+ejTN0td3IvwUlDc6iJ196x8pEG9LahuMyGdIZ2vnEnzjKkGe9
	 gy2dDjlKT5tlQsuLqSEKKiQPvUnGkONmspup13VQoVhE2chbBELGN5YbkW/wfgLixVzUw
	 XGBvht1kjTS6cwSIoG9zI2bBSPysCRK8oNdVyUeg0PSSchwsMw1CS0lDgxOi+J5Il/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x2wa8Z9a;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF29606A31F
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 12:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AF29606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x2wa8Z9a
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38d03109f4cso561958eec.0
        for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 04:21:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798114907; x=1798719707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sRVXByB+onutpz53JdBqQgGdsCHQNm6Ki+DsA1VJVWs=;
        b=x2wa8Z9atdJu3/C3WKA/Gvqs6wHPGJ5BEJ7Fm2Lcrn1rOMR49mZpoxRiW4KgEfGgPq
         JkgDZLpYVS8IbcHOhqlGRuwwb8MH/dgzP421PeUbB+bkY1dXhNKQVcwQD/J/qZHTYu2E
         lnzysu0N5bq9YrzKli8Kzx221nKy9ECg3TIC6YatZwwydkjj4cg+DoK3xJCvuxySxV+A
         29z4t1c31bmjFfn1JIPiQsNam8rbmrENYtW9j1W0E1y4ifn9Bbm6QnFMLWgzD5500pN0
         aJUh0YSKMxFv2nw9P3ROQBR7ntRn5CDYC45v7jcbdxBiUKBWokiDHYe7KERZ5rcA40B7
         HBdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798114907; x=1798719707;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sRVXByB+onutpz53JdBqQgGdsCHQNm6Ki+DsA1VJVWs=;
        b=NxDwRDIC7K4ioeDVfGRHUZPBBI4w8rdUAvWoPv9jty5KX7S8rfyPWVtVStBI228VGO
         sa4IeGBEo0DolHgljivi0FnJLEo+Q2chnkxSjEF9m/migfjz/J4FE1Ne2sHH8Xk77grn
         qRN3Mj2J5gEUKqAzoIov0VkJl0rsEfDbq6DS+MLDFqvSvLxlASTFpO4r9smDtBOOHX3E
         O7pHt7kACL8XRiCDZQ7gaLccYtrtlawm3GD1E3d/N3MDUXYcveFBZ68Ojf8oDgXtLvW9
         ZoPC0k/ghAlw+dYsOAJe1hS2Sdtm4xN7/J4BAE8MTADZm208tElCM5Q3pI3hR5unw4BN
         jgKw==
X-Gm-Message-State: AB4q+uFZ5guU2ydE4R0T14OewQKgLq3ker5gM0Uwf48St7ZjdoPibIIL
	pM7XFsAx2ril7ZOrLWfI6JuC6QJB9d8kwstGqZZjGEW+LIgU7JX0ATA/D6Lfhxoc3fiD+w==
X-Gm-Gg: AZFdTZdD9ALrSBiKjnPgWCjN0PnJ8x3MGUx0xr7L4RBV/WvhkKWTXnl9x4bK3qPUDns
	7rJzvZTXreURDTa22tEoxpjA8+F3wxwFcuuwz099jR2qCe6VQ26leKI4UEzZOaC9/djL1CJi3jw
	W5yI5Iv8jOftK3C7ZwUE0JKYyStbkd1sztS2+kXlFV3bCKBf9612liRkw3bK3pD6UcavHxzmu2o
	U1yAAzn/YMV4szfekq56oQmvQ0WIpWjWCbRIT1/U+pbJu9pfgto93RRj6xHVdy6L4KxkB9fXLZ+
	4KEjkrxaq8nNNJpGxNYrCjbl9TMGon6Udqet/Yt4uU+fzM5U34L55ySYjRFSqh2AyNMYrWm1xP0
	RXweVN3ZRllqxUedMoI/YKBB9TbWG//WKyBDxOBye7NjEakwHLfIw32LLT2PJBPgx1Hw/CKlrvn
	sW3fVrls8drBLYNlYT95EAvh6OXh6/T53dp05JNRK1hFpbcwBzGx14uv/IwU5WB7MtJFM6DGajg
	9Tq+HxC7b8mXCJkXjiN0Ww3v4cxkw/EN5BdwdDzhpGwqzo8LovbFj3/TgX7PTMLUL8kdZqWkRXU
	H7O+Vn0JMdyYOI3v1l2ria06Xbjur/xY2mwF8Vr/9SANn9ktO0mQYPzSNScxoOhil7/W64V3Wx+
	uyc7UQjVCiKc=
X-Received: by 2002:a05:7300:507:b0:38a:cbdb:3693 with SMTP id 5a478bee46e88-38b277f5350mr12831258eec.27.1798114906377;
        Thu, 24 Dec 2026 04:21:46 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm6719538eec.12.2026.12.24.04.21.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:21:46 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: linux-kselftest@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	shuah@kernel.org,
	miklos@szeredi.hu,
	amir73il@gmail.com
Subject: [PATCH] selftests/ovl: test RWF_NOAPPEND on an O_APPEND file
Date: Thu, 24 Dec 2026 12:21:42 +0000
Message-ID: <20261224122142.969434-1-xqjun0315@gmail.com>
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

Before commit afa735786a89 ("backing-file: pass RWF_NOAPPEND to
synchronous writes"), overlayfs could append data even though
pwritev2() returned success. The synchronous write to the backing
file lost RWF_NOAPPEND, so O_APPEND took effect again.

Check that a write with RWF_NOAPPEND overwrites the middle byte of a
three-byte file without extending it. A second positional write on the
same descriptor without RWF_NOAPPEND should still append.

Probe RWF_NOAPPEND on tmpfs when creating the upper file so that a
failure on overlayfs does not turn into a skip.

Made with an AI coding assistant, reviewed by the submitter.

Link: https://lore.kernel.org/r/20261101123440.3184069-1-amir73il@gmail.com
Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Tested on x86-64 under QEMU on mainline (19ccdec18fd3) and linux-next
(742bc5bf1c12). The test also passed on mainline with redirect_dir
and metacopy enabled by default.

With afa735786a89 reverted on mainline, pwritev2() returned 1 but
pread() returned four bytes instead of three, as expected.

 .../filesystems/overlayfs/.gitignore          |  1 +
 .../selftests/filesystems/overlayfs/Makefile  |  1 +
 .../filesystems/overlayfs/noappend.c          | 68 +++++++++++++++++++
 3 files changed, 70 insertions(+)
 create mode 100644 tools/testing/selftests/filesystems/overlayfs/noappend.c

diff --git a/tools/testing/selftests/filesystems/overlayfs/.gitignore b/tools/testing/selftests/filesystems/overlayfs/.gitignore
index e1410fee2..9f589f50c 100644
--- a/tools/testing/selftests/filesystems/overlayfs/.gitignore
+++ b/tools/testing/selftests/filesystems/overlayfs/.gitignore
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0-only
 dev_in_maps
+noappend
 set_layers_via_fds
 idmapped_mounts
 automount_in_layer
diff --git a/tools/testing/selftests/filesystems/overlayfs/Makefile b/tools/testing/selftests/filesystems/overlayfs/Makefile
index ace75f562..77597d195 100644
--- a/tools/testing/selftests/filesystems/overlayfs/Makefile
+++ b/tools/testing/selftests/filesystems/overlayfs/Makefile
@@ -7,6 +7,7 @@ LDLIBS += -lcap
 LOCAL_HDRS += ../wrappers.h log.h
 
 TEST_GEN_PROGS := dev_in_maps
+TEST_GEN_PROGS += noappend
 TEST_GEN_PROGS += set_layers_via_fds
 TEST_GEN_PROGS += idmapped_mounts
 TEST_GEN_PROGS += automount_in_layer
diff --git a/tools/testing/selftests/filesystems/overlayfs/noappend.c b/tools/testing/selftests/filesystems/overlayfs/noappend.c
new file mode 100644
index 000000000..cad03627d
--- /dev/null
+++ b/tools/testing/selftests/filesystems/overlayfs/noappend.c
@@ -0,0 +1,68 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#define _GNU_SOURCE
+
+#include <errno.h>
+#include <fcntl.h>
+#include <linux/fs.h>
+#include <sched.h>
+#include <sys/mount.h>
+#include <sys/stat.h>
+#include <sys/uio.h>
+#include <unistd.h>
+
+#include "kselftest_harness.h"
+
+TEST(overlay_noappend)
+{
+	struct iovec iov = { .iov_base = "abc", .iov_len = 3 };
+	char buf[5] = {};
+	int fd, ret;
+
+	ret = unshare(CLONE_NEWNS);
+	if (ret && (errno == EPERM || errno == EINVAL))
+		SKIP(return, "Cannot create a mount namespace");
+	ASSERT_EQ(0, ret);
+	ASSERT_EQ(0, mount(NULL, "/", NULL, MS_REC | MS_PRIVATE, NULL));
+	ret = mount("tmpfs", "/tmp", "tmpfs", 0, NULL);
+	if (ret && errno == ENODEV)
+		SKIP(return, "tmpfs is not available");
+	ASSERT_EQ(0, ret);
+	ASSERT_EQ(0, chdir("/tmp"));
+	ASSERT_EQ(0, mkdir("lower", 0755));
+	ASSERT_EQ(0, mkdir("upper", 0755));
+	ASSERT_EQ(0, mkdir("work", 0755));
+	ASSERT_EQ(0, mkdir("merged", 0755));
+
+	/* Probe flag support on tmpfs, not on the overlay under test. */
+	fd = open("upper/file", O_CREAT | O_WRONLY, 0600);
+	ASSERT_GE(fd, 0);
+	ret = pwritev2(fd, &iov, 1, 0, RWF_NOAPPEND);
+	if (ret < 0 && (errno == EOPNOTSUPP || errno == ENOSYS))
+		SKIP(return, "RWF_NOAPPEND is not supported");
+	ASSERT_EQ(3, ret);
+	ASSERT_EQ(0, close(fd));
+
+	ret = mount("overlay", "merged", "overlay", 0,
+		    "lowerdir=lower,upperdir=upper,workdir=work");
+	if (ret && errno == ENODEV)
+		SKIP(return, "overlayfs is not available");
+	ASSERT_EQ(0, ret);
+
+	fd = open("merged/file", O_RDWR | O_APPEND);
+	ASSERT_GE(fd, 0);
+
+	/* Only the first positional write should override O_APPEND. */
+	iov.iov_base = "X";
+	iov.iov_len = 1;
+	ASSERT_EQ(1, pwritev2(fd, &iov, 1, 1, RWF_NOAPPEND));
+	ASSERT_EQ(3, pread(fd, buf, sizeof(buf), 0));
+	ASSERT_STREQ("aXc", buf);
+
+	iov.iov_base = "Y";
+	ASSERT_EQ(1, pwritev2(fd, &iov, 1, 0, 0));
+	ASSERT_EQ(4, pread(fd, buf, sizeof(buf), 0));
+	EXPECT_STREQ("aXcY", buf);
+	close(fd);
+}
+
+TEST_HARNESS_MAIN
-- 
2.47.3

