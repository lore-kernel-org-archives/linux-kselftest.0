Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798826153;
	b=vy6vu4vTo2J87aXfudLz4UcauztTM88JXF6rGpXGfz6DZbBYfIdubSrV1xvR1DDAxfR5
	 d45l5xL94O6Bi1Rkqo6YJX6YPIlkmHc9FrvYzHERbP4pERBuEW4hqF/B9FKGw/P5I6ag0
	 0f/eblxK/jGCesAqH/lAKM5gMe08sb3TfddbHZAWLvkbYqCazW+6DqVcqgNjsQ/tnawSq
	 bqbShpkn4OEvL2yZGgaKF6cGLTrdER8x0ESjNYTcGM5P4gEPyKd8in3eM6+ZFjqxeEJ+r
	 CZ1RscCsHzToLfNVI6nUXx/vo+jmfX6iQ1I+tqumWK7S4waM2gvvRh2F4gWQxvloS+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798826153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Axer3ppq1udzA9hU3RwlWa6vYEK2x2yfZDy7zz2how=;
	b=XrZUyVeMP/5XpvsDN18kaSxpDqFAkrY4TkUD+ri6zagBh1Cueixea27TAX60ndJ/6mIn
	 Y2uQG4uek/Ujc5Mf6i7tr49qfxm+GboxZysRkLFy72i7wSGsYn4/sJFVqVmkY/ml3Oq6e
	 faGSMKSO4+Msq4CjZ9+MyiprAIus7F6wM+M41czpQBFO1ZgXbEM/HgXIyt+M01Qe4MJqt
	 G+UsMuCtVtPIlGmq/qzyP2AuA1/BhDtu+sbajS9z006JReFSGuPtU42ZQnoBxMUtgmxHn
	 XC6dYd7L/qwQ+9RI7Q5jd+PLbYqZE2QWWtgUDmszuKdx1c7Ae345r3Q/IG+sz7i3C7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNFs9i0e;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94EE2606A31F
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 17:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94EE2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNFs9i0e
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f59b2ae0f8so11417085ad.2
        for <linux-kselftest@vger.kernel.org>; Fri, 01 Jan 2027 09:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798826152; x=1799430952; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Axer3ppq1udzA9hU3RwlWa6vYEK2x2yfZDy7zz2how=;
        b=pNFs9i0esA763R4/jFkbpc3g/ctL2YLWWHGsRNOxt1xPuWIvDfbQnlbbkXtaZcXUzz
         Tah7nAUsRUBQppmFMXvGxbVgJS5fMTwDlAHNrVkAui76jbKdIPOXlCPKfKr+GAmhqGAJ
         xsX+09m2FZuBHGTyYvRg+Y7NRjN0RmrEI3wSBHVdTx8LeuPYp2QoTx/ivcee54WYZHSQ
         egKjEYl8D8HlfhEe9tfpMJKF87a4+00PsHKqB/c4dYejszvUTrNEi1hRRenX13dh3Txy
         HL1eNCCeXAJvofvubp+SWhWsBRSBpxk97bV8Y7AqXlKNwtljsnLsmyPovQ/aJFi2an56
         2ssw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798826152; x=1799430952;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Axer3ppq1udzA9hU3RwlWa6vYEK2x2yfZDy7zz2how=;
        b=D6A/aM4hDR2AvHbDzI8HFUQvnKKTvsPjPMKVmAn+yNusIdYMYaLZSSCUp0Jb4oL+F1
         bSqDnKHODs2q7hG1bCin8V0ETiLpLCm45ZEOnZQ6gqI4sAJclyTwPK7kUuzWWNZeZMZI
         f8yp5U2YyKJGA6o7bg5roIx/56MUsFwl3vD2BOKaCROUDjL1caoi9LsG8AvAy9JGu+iZ
         7cnyoehbpoD9ROAa3J3ZJbM/+41hKAqq+ybwWwMVSM9mQiFrfHl322iTSAFOSTp2+i7Z
         wO2teOvpJBPSrHlXwGEY0Yjymckkf78wkJ6sCJTLbsXOffSy+GWLeObjNRM0tBGSiu69
         BqJA==
X-Forwarded-Encrypted: i=1; AL+hErFcgUEX4ZN0MPlR7uBRMqiRYcUdqlVhvypf8MFVau2I9Pel7EUGE61xDiC0YJRtyVtVN6VvigjrKyFRb6Yimcg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNOVxdXemh06hDkCvuPdsOTFhW757YpiEYRSxZvHGX38l0uq6x
	JpX9fM3CfEb4akgBaMyoyscBpx4F1tZv9owHI7FikGXHkpE4VPmiOU26
X-Gm-Gg: AZFdTZeMzbGtyFua8TuA/ZdNKicQMqCbitCiLBvoeBr8rz9KGOaqbdaekqLUVi+gDiK
	xXo6bayNYJa3arvggnrCFjkajL0d4+xaP0V/W6kMx21ZccyjXg2s2wnXtnhR6L7HiQiNdWrqNLV
	XETpFr1LXuCtUSluCefT6tAxsbTDCBylrnk655Q+GA9bLiOLLTq+9wMwv7DkGZDwQ0l0Dn1Updu
	neYtn3G8+1M/yVLykqPXRjoJzA8YfSP5v2LX0h2/bqVYPLlLPEOD5/s0i9N4bHnllNHIiWoZajK
	MTqyrEUXF7e1nGgTx5Vwyncs4jfJgNt5TE6KQq2RNhlYJMaEDqvokVJMwiYFtGLG22tRlZL7IGO
	KJygO1vcmNZfjcp81WTteW/cd2fxo3qC4q0YaNhLfBAWGuEqM31toRuY8NdFnwqPKm5F8BITbgv
	hoP1xqkc8x5wvyZfVEtkxyb5rBUbrGVESFbLE0nXroVRso7xT0XJDYTd/WOCn4rcuG1Wzaa2sDS
	GPzxpfJiBBlJNkWGmga05xO7uYi00y35iLuotta1kOpTPcgoL0RJaehUchmXroqr/BCptFLEVLg
	E7rT9L/75nYMFuoLcwrVauYpugp/kb/9RUn4+jbMnYOn5d4N3xv7IhHUofutpciGtNYEAX/ovtf
	C
X-Received: by 2002:a17:90a:d2c7:b0:3be:dbbc:b6f5 with SMTP id 98e67ed59e1d1-3bedbbcb9b8mr653543a91.0.1798826151813;
        Fri, 01 Jan 2027 09:55:51 -0800 (PST)
Received: from localhost.localdomain ([2401:4900:884b:fd3b:c6af:e0ec:8672:521b])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm65961090a91.8.2027.01.01.09.55.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:55:51 -0800 (PST)
From: Ankur Kumar Agarwal <ankur.agwl.linux@gmail.com>
To: Shuah Khan <shuah@kernel.org>,
	Kees Cook <kees@kernel.org>
Cc: Andy Lutomirski <luto@amacapital.net>,
	Will Drewry <wad@chromium.org>,
	linux-kselftest@vger.kernel.org,
	Ankur Kumar Agarwal <ankur.agwl.linux@gmail.com>
Subject: [PATCH] selftests: harness: Embed no_teardown in struct __test_metadata
Date: Fri,  1 Jan 2027 23:25:22 +0530
Message-ID: <20270101175522.23735-1-ankur.agwl.linux@gmail.com>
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

__TEST_F_IMPL() already allocates struct __test_metadata with
(MAP_SHARED | MAP_ANONYMOUS), so allocating a separate shared page
just for no_teardown is redundant.

Change no_teardown from bool * to bool inside struct __test_metadata,
remove the extra mmap()/munmap(), and pass &_metadata->no_teardown
to __atomic_test_and_set().

Signed-off-by: Ankur Kumar Agarwal <ankur.agwl.linux@gmail.com>
---
 tools/testing/selftests/kselftest_harness.h | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/tools/testing/selftests/kselftest_harness.h b/tools/testing/selftests/kselftest_harness.h
index 29a19bc87084..d58d7dbdd57b 100644
--- a/tools/testing/selftests/kselftest_harness.h
+++ b/tools/testing/selftests/kselftest_harness.h
@@ -416,10 +416,6 @@ static inline void __kselftest_memset_safe(void *s, int c, size_t n)
 		FIXTURE_DATA(fixture_name) self_private, *self = NULL; \
 		pid_t child = 1; \
 		int status = 0; \
-		/* Makes sure there is only one teardown, even when child forks again. */ \
-		_metadata->no_teardown = mmap(NULL, sizeof(*_metadata->no_teardown), \
-			PROT_READ | PROT_WRITE, MAP_SHARED | MAP_ANONYMOUS, -1, 0); \
-		*_metadata->no_teardown = true; \
 		if (sizeof(*self) > 0) { \
 			if (fixture_name##_teardown_parent) { \
 				self = mmap(NULL, sizeof(*self), PROT_READ | PROT_WRITE, \
@@ -438,7 +434,7 @@ static inline void __kselftest_memset_safe(void *s, int c, size_t n)
 			/* Let setup failure terminate early. */ \
 			if (_metadata->exit_code) \
 				_exit(0); \
-			*_metadata->no_teardown = false; \
+			_metadata->no_teardown = false; \
 			fixture_name##_##test_name(_metadata, self, variant->data); \
 			_metadata->teardown_fn(false, _metadata, self, variant->data); \
 			_exit(0); \
@@ -447,8 +443,7 @@ static inline void __kselftest_memset_safe(void *s, int c, size_t n)
 			_metadata->exit_code = KSFT_FAIL; \
 		} \
 		_metadata->teardown_fn(true, _metadata, self, variant->data); \
-		munmap(_metadata->no_teardown, sizeof(*_metadata->no_teardown)); \
-		_metadata->no_teardown = NULL; \
+		_metadata->no_teardown = true; \
 		if (self && fixture_name##_teardown_parent) \
 			munmap(self, sizeof(*self)); \
 		if (WIFEXITED(status)) { \
@@ -464,7 +459,7 @@ static inline void __kselftest_memset_safe(void *s, int c, size_t n)
 		void *self, const void *variant) \
 	{ \
 		if (fixture_name##_teardown_parent == in_parent && \
-				!__atomic_test_and_set(_metadata->no_teardown, __ATOMIC_RELAXED)) \
+				!__atomic_test_and_set(&_metadata->no_teardown, __ATOMIC_RELAXED)) \
 			fixture_name##_teardown(_metadata, self, variant); \
 	} \
 	static struct __test_metadata *_##fixture_name##_##test_name##_object __maybe_unused; \
@@ -476,6 +471,7 @@ static inline void __kselftest_memset_safe(void *s, int c, size_t n)
 		object->name = #test_name; \
 		object->fn = &wrapper_##fixture_name##_##test_name; \
 		object->fixture = &_##fixture_name##_fixture_object; \
+		object->no_teardown = true; \
 		object->teardown_fn = &wrapper_##fixture_name##_##test_name##_teardown; \
 		object->termsig = signal; \
 		object->timeout = tmout; \
@@ -927,7 +923,7 @@ struct __test_metadata {
 	int trigger; /* extra handler after the evaluation */
 	int timeout;	/* seconds to wait for test timeout */
 	bool aborted;	/* stopped test due to failed ASSERT */
-	bool *no_teardown; /* fixture needs teardown */
+	bool no_teardown; /* fixture needs teardown */
 	void *self;
 	const void *variant;
 	struct __test_results *results;
@@ -1208,7 +1204,7 @@ static void __run_test(struct __fixture_metadata *f,
 	t->exit_code = KSFT_PASS;
 	t->trigger = 0;
 	t->aborted = false;
-	t->no_teardown = NULL;
+	t->no_teardown = true;
 	memset(t->results->reason, 0, sizeof(t->results->reason));
 
 	snprintf(test_name, sizeof(test_name), "%s%s%s.%s",
-- 
2.47.3

