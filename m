Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910644;
	b=ImLN20hKtMebyTrtIAxyIi9IPjnMKDEZR5QXO7chXfm3dIfOL4BzkGCv8RjuI3LpYeoN
	 iIK5DG98ufqCO6DKFhSi5OFMdB/pglZcuXfgLG7NBv0xVd3NxOsbMdLBhzRxtmdDzPZo/
	 Y+ntRV9gB7sCj3+jaE4ZHU7GM4EQMs82X/q/BDOdEJjNUVqbk0jx2wYKiKU4sHew2mfnN
	 A/WyZjaSy9lqAq4AyK9o9njFBd3AZwNDs3sIk5B5swSzGf18G/wqO2V8NuFG9vqP/qPmi
	 fTIAtEU7sGgA16vH+M7CoNOQBXRA/ygceQamBBaU/v71/uMTTUwaQc7Xi7UrealIBZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EgIIG9hkYT1GGc2X/fhcuYOmwQtvGLuFdS2o+ppE4to=;
	b=qamED3N2N7lT3dZCDb2oAOHUkMLdU57zNXX4MB2gWxOPP8mZzjIF3LAGT8mg0kIiJP80
	 njdOLC8NfnTensUoDea4OWnAyNv/ZEXiDfGQK3QZLSaLirGik97zxbVc25FKCFysz5ri7
	 Su8go8KnZ2HG/9HnP+WLS2TxvsNe0qDIK1/PT9j/hrBD8Zlp7sE6kRTZa1KCcChE9CHC/
	 NCGMuZhUf8GyzW0ZjqwTihRXyJsJDlpbsoftId7eNJYqZ03K0woNI60IL2Vb4ZVdVkuHK
	 3xTVHhoale1XXwNJQZbFFN6CC8G2qWdfQlX5KxYV8EVqfXdhg6UkmygUO30GvJM3K1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oh2I0xEZ;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A7D606A333
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 03:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9A7D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oh2I0xEZ
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f5a104417eso3008115ad.0
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 19:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797910643; x=1798515443; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EgIIG9hkYT1GGc2X/fhcuYOmwQtvGLuFdS2o+ppE4to=;
        b=Oh2I0xEZYnzXanN4j/pGbfbRwSkbmtfIKt5z790vw0e9Hraszfah35J2aGeuagtW4E
         6l3tJX1dO2fVeQog9xWd8JUsaAaGsPm5HDrc6m22knHXh/7V1vzPz6O6mNM4oLlYbZOT
         O0yr8Sa2bZ8EonucceRkaLW28zplciQr+22/rPrBqcKJr+EDOPJiXb1VsilW+0/MJvD0
         lwpASw4WE0c2yws0rY/cBR29ut96ma/mU3rojKJpE4EwGZ4VMUUbYtYUYv7I2kD/TUci
         HpKRmKjU3z0EYf4/TRGoP6tGXMYA1IUeR6a2hGjsmN/xePhV1WXHxohjZpIGNH7bFMDm
         vSzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797910643; x=1798515443;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EgIIG9hkYT1GGc2X/fhcuYOmwQtvGLuFdS2o+ppE4to=;
        b=yqsmCKZgEPp5B6iCW2+nHQjo+030a2G3rLufD9jCtPrIw4uOHWwcAA/3mMMW5gQqSg
         DgAGDK/noTsU66ZetiCtbvhqtiI9j16ABO1fPlKq+RRydJMJNPGI6FOnuX23uCcYDWJK
         bk+E0VP018gcfxtEnBHtipJVhhTv3RIUEWyqmbG0PKf/566vIYWEFNz0ulcRxk/iJVQi
         s+f35J/TpGdVV8BrqQzV+BnjZzoUn1p/7d/afzhbxb7RAY3MhQoLSXw9NDzqvrs/gZEv
         eApdIrQ87obaQvAx/eQnJPtuyDxdHu6mDubkXgI5+NrEhH7/2hn4as5JiW3m0GlqZrzT
         krKQ==
X-Forwarded-Encrypted: i=1; AL+hErEDn5Qa2cSpvFa3okazDTd3LVOj5tMD4ODlxZ9jvlqkMb9GwMOQQJB8a/+FEEJlNsXGC/pD1y4pKpCWdSa5Lbo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSvWdRn6Cw9YsR09Ubk6HSO2CcspZEmHD8+SdtxvprQUkrZ2ak
	uLJfs0RMpaFZR9NTz7Ch6cnWIb02kdmIU97U6l2leiiyOxIk1sE56Omo
X-Gm-Gg: AZFdTZfnXkKV3r9y73+ZZD9avOQdtG1/tks/YF9nzsWd0q7VAk9jYQDXh0MYd3qEwT5
	0oKv6LijFTF+bXS73C93OetJuzHcoDgx56ZnsxsEp4urKO4fwtQCHS4aOkmnHNHg1hpxakI4ReZ
	r75XGjyL/VZ0osudtIbfjhx/pnIXMaevvsUYGj5ta3qDrLvo3inSIlvkSS2d9DsNCeJxh7HTLQp
	dTVee2JXlkkaZxlNkc9CH6T60eEtjxX7Y+7z9Bs+Ro4+4vvpcu0stcn2q7TQyaCBbI+Au2sbXOm
	dBI7XBCI2VGfipSMAE8nWa0u4Q9IRFCGqopXruEF0EWtYKfQpO97G17vxtLQu8HruRxFxoxMymo
	VYqYtvnEIEmMFy02UkBYOuaCsUYnFZcwVi0qOkoMbn38i5fEuXTqvhZJlGrdcJFJve4XUogBjzY
	8FEpkCUlonX61toIj84WWofb0mj7Z3upTNAVnO3xWSReTRX772pFd7Fuut+nP8R8vhl2axksyCN
	vxXjIRZP3OxBMEV4Lv6Ln+UcetOkvsmsQOTi6I8swTphvXxqS+ezUbkFgIkvusINfTJlZ3sexSn
	Ub4tr8SCupBhSPRnDEwlGRsQE38Sle5dQCpjsx11FJRskaI3GgtsSSIfTRFvuyAuYEUtO1jxV9/
	9xre1fR6dVP527XD/hnLiZ/y+DJMlyYg6vLC6
X-Received: by 2002:a17:903:19c3:b0:2f7:2c04:e546 with SMTP id d9443c01a7336-2f765999278mr12204725ad.16.1797910643020;
        Mon, 21 Dec 2026 19:37:23 -0800 (PST)
Received: from C9P9279WY4 (151.240.142.34.bc.googleusercontent.com. [34.142.240.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f723f39adasm36813925ad.61.2026.12.21.19.37.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 19:37:22 -0800 (PST)
From: Ng Tian Xun <luckilystar08@gmail.com>
To: linux-fsdevel@vger.kernel.org
Cc: brauner@kernel.org,
	axboe@kernel.dk,
	viro@zeniv.linux.org.uk,
	jack@suse.cz,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Ng Tian Xun <tianxun.ng@bytedance.com>
Subject: [PATCH] eventfd: Preserve batched vectored writes
Date: Tue, 22 Dec 2026 11:37:09 +0800
Message-ID: <20261222033709.28786-1-luckilystar08@gmail.com>
X-Mailer: git-send-email 2.50.1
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

From: Ng Tian Xun <tianxun.ng@bytedance.com>

Before the write_iter conversion, writev() submitted each iovec
separately to eventfd_write(). Two eight-byte entries therefore
updated the counter twice. The iter callback instead requires eight
bytes across the entire vector, rejecting previously valid batches
before changing the counter. For example, entries of 2 and 3 now
return -EINVAL instead of writing 16 bytes and leaving a counter of 5.

For larger userspace vectors, process complete eight-byte segments
and return any progress if a later segment fails. Skip empty segments
after a complete write, as the VFS fallback did. Keep support for a
single eight-byte value split across segments and retain NOWAIT
handling. Revert the iterator only for the value that was not written.

Add selftests for complete and partial batches and for a split value.
The patched kernel passes both tests on x86-64 and arm64. The stock
kernel fails the batch test, and the pre-conversion control fails
the split test.

Fixes: 6f4eb6962bef ("eventfd: convert write to write_iter")
Signed-off-by: Ng Tian Xun <tianxun.ng@bytedance.com>
---
 fs/eventfd.c                                  | 32 +++++++++++++--
 .../filesystems/eventfd/eventfd_test.c        | 41 +++++++++++++++++++
 2 files changed, 69 insertions(+), 4 deletions(-)

diff --git a/fs/eventfd.c b/fs/eventfd.c
index 9b84823a9dfd8bffae95584e0a989f127498bc9e..685fc1f825290ac1b55a300326fc0d99737b24af 100644
--- a/fs/eventfd.c
+++ b/fs/eventfd.c
@@ -244,19 +244,19 @@ static ssize_t eventfd_read(struct kiocb *iocb, struct iov_iter *to)
 	return sizeof(ucnt);
 }
 
-static ssize_t eventfd_write(struct kiocb *iocb, struct iov_iter *from)
+static ssize_t eventfd_write_word(struct kiocb *iocb, struct iov_iter *from)
 {
 	struct file *file = iocb->ki_filp;
 	struct eventfd_ctx *ctx = file->private_data;
 	ssize_t res;
 	__u64 ucnt;
 
-	if (iov_iter_count(from) != sizeof(ucnt))
-		return -EINVAL;
 	if (!copy_from_iter_full(&ucnt, sizeof(ucnt), from))
 		return -EFAULT;
-	if (ucnt == ULLONG_MAX)
+	if (ucnt == ULLONG_MAX) {
+		iov_iter_revert(from, sizeof(ucnt));
 		return -EINVAL;
+	}
 	spin_lock_irq(&ctx->wqh.lock);
 	res = -EAGAIN;
 	if (ULLONG_MAX - ctx->count > ucnt)
@@ -277,9 +277,33 @@ static ssize_t eventfd_write(struct kiocb *iocb, struct iov_iter *from)
 	}
 	spin_unlock_irq(&ctx->wqh.lock);
 
+	if (res < 0)
+		iov_iter_revert(from, sizeof(ucnt));
+
 	return res;
 }
 
+static ssize_t eventfd_write(struct kiocb *iocb, struct iov_iter *from)
+{
+	size_t count = iov_iter_count(from);
+	ssize_t done = 0, res;
+
+	if (count == sizeof(__u64))
+		return eventfd_write_word(iocb, from);
+	if (count < sizeof(__u64) || !iter_is_iovec(from))
+		return -EINVAL;
+
+	while (iov_iter_single_seg_count(from) == sizeof(__u64)) {
+		res = eventfd_write_word(iocb, from);
+		if (res < 0)
+			return done ?: res;
+		done += res;
+		iov_iter_advance(from, 0);
+	}
+
+	return done ?: -EINVAL;
+}
+
 #ifdef CONFIG_PROC_FS
 static void eventfd_show_fdinfo(struct seq_file *m, struct file *f)
 {
diff --git a/tools/testing/selftests/filesystems/eventfd/eventfd_test.c b/tools/testing/selftests/filesystems/eventfd/eventfd_test.c
index 1b48f267157d2ce3573f2ade8d7023aca6fad0f9..859480ea1ee0a0ff60e223c5c7a273dcca4618b1 100644
--- a/tools/testing/selftests/filesystems/eventfd/eventfd_test.c
+++ b/tools/testing/selftests/filesystems/eventfd/eventfd_test.c
@@ -11,6 +11,7 @@
 #include <pthread.h>
 #include <sys/epoll.h>
 #include <sys/eventfd.h>
+#include <sys/uio.h>
 #include "kselftest_harness.h"
 
 #define EVENTFD_TEST_ITERATIONS 100000UL
@@ -213,6 +214,46 @@ TEST(eventfd_check_write)
 	close(fd);
 }
 
+TEST(eventfd_check_writev)
+{
+	uint64_t values[] = { 2, 3 };
+	uint64_t count;
+	struct iovec vec[] = {
+		{ .iov_base = &values[0], .iov_len = sizeof(values[0]) },
+		{ .iov_base = &values[1], .iov_len = 0 },
+		{ .iov_base = &values[1], .iov_len = sizeof(values[1]) },
+	};
+	int fd = sys_eventfd2(0, EFD_NONBLOCK);
+
+	ASSERT_GE(fd, 0);
+	EXPECT_EQ(writev(fd, vec, 3), sizeof(values));
+	ASSERT_EQ(read(fd, &count, sizeof(count)), sizeof(count));
+	EXPECT_EQ(count, 5);
+
+	vec[2].iov_len = sizeof(values[1]) / 2;
+	EXPECT_EQ(writev(fd, vec, 3), sizeof(values[0]));
+	ASSERT_EQ(read(fd, &count, sizeof(count)), sizeof(count));
+	EXPECT_EQ(count, 2);
+	close(fd);
+}
+
+TEST(eventfd_check_writev_split)
+{
+	uint64_t value = 7;
+	uint64_t count;
+	struct iovec vec[] = {
+		{ .iov_base = &value, .iov_len = sizeof(value) / 2 },
+		{ .iov_base = (char *)&value + sizeof(value) / 2, .iov_len = sizeof(value) / 2 },
+	};
+	int fd = sys_eventfd2(0, EFD_NONBLOCK);
+
+	ASSERT_GE(fd, 0);
+	EXPECT_EQ(writev(fd, vec, 2), sizeof(value));
+	ASSERT_EQ(read(fd, &count, sizeof(count)), sizeof(count));
+	EXPECT_EQ(count, value);
+	close(fd);
+}
+
 /*
  * A read(2) fails with the error EINVAL if the size of the supplied buffer is
  * less than 8 bytes.
