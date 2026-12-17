Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527489;
	b=cjiq3Wg47J3NfRRXzacmXFUZYvsDQ1se/8rmlJCjrlXacGKO9ucdBH05G8uVMpA5k2ui
	 oZ1rJtUaUD6FtMAqJYOgcpMYBaJIROGNhWJ8wCP6BW42mitYW3Vjm27AVk++za84tQGbV
	 jSWkwtDZVdiPnYmMfFo+zzpxYaLJ9rarQSFq4IXdCkNYhmeRbsLNM5bX9LT7kOVfS+4zu
	 TZ/HzoW6CdMl4GEpvx2EPwKOAE5P38asozy8if1vZlJ8rfGxbX7SH3ULchqfYceNP+3oL
	 FYXuz2E/Te5DykXnfbP47udGCNE3M7ouysxhAjzdfK79o5VaeUTINplai/GjJhyh5fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0naJpRAN61k8reZ9sSf6jKRKY0FdX5QYKcnzLapHB+k=;
	b=zVkFqgQbr2lQk+ONxbmfXSTiI5ynLOFYVW02D1dIeS+vT9v0W70vX5TTQJLNuGsOvLnO
	 1kU35paJlRKkNhPwOGW/qQA+/NrdWH3xrVrOoZr6rpGbZI9TreOgp71lR9dlreUwPdKOM
	 mGev+IayYKfCWsn/y3EbStW+ngp4lChcIGfD5XlbAmmuai0v7uU6d+3pIk0fpS0KtpKcu
	 1feUYt4RHAkcmus282xhXAbeVVIvLPgk5hCAqqi9k7+zZAPrXYZr9DJIuk+FbYy85vxxr
	 POGFV7ZCxZPRkwBMzBVlYQF57c4speaD/HJTfQdoHDp2G+nGIBjn0KeO8sUvQQlsPag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OCaN9jSM;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0773606A691
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0773606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OCaN9jSM
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-49d05d51553so7358185e9.2
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 09:11:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527487; x=1798132287; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0naJpRAN61k8reZ9sSf6jKRKY0FdX5QYKcnzLapHB+k=;
        b=OCaN9jSMD4YDesfG+4jlmBDQW9Db6orw6nUJnKTUbbL0vLcC9i69JTRJ11A+SG7L9l
         vIqluat9XDrnfHdxhmU7b9m2BDjR/QxwqWrT6Q+ZVilQuqyC7y/MxFlNeeBS/ijO/xkx
         BzxiWAQF6KJpH1p3WMHfAwlsw5inkAKW3NDRvr26kyQkb5yzo+MJztjU3A2nJIEfTgFP
         HM5P+ZnuivaIkT77ltr3VWERmYepL/Y2cinS1ZSGLcPgqwRZnJcTdYZsirWkfN3cNC9W
         DwUo44GuQE7SG9Fq5n/QNSCAnH8vU1sJCAGPs8h14YJuCGXM9akicQTEf3bbv9VTtmvz
         xMoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527487; x=1798132287;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0naJpRAN61k8reZ9sSf6jKRKY0FdX5QYKcnzLapHB+k=;
        b=0bWLwPmYRv5Gccy0T0dx/TJeSMeSwMSHaZUUd9a5k3uG6HID1OiGFnCDTfNCRQkcHV
         4wDnx9I4eaf+LzEExTrX7yxbqPtAuX0UW19JYqpi41yG57GAnzHVT3hsEiJPNTtsWVEn
         46q4r5xY6ZmAHZVPTTPG5vFyYwlKAtY7dqgU2a1wT/Qnbbvv70xlgosjjPg7DtJk/yHA
         KvUvyDaw6AJitxIpgfuDgdYvR+23qQE0ljzGsu9nGlYnYUiXONcj3j/wU0Ym6QwLRJFt
         vTzCdBI74ml8fE72apll8LfsAucK0DgFIwD46V+6p+zodsQrJGmFAZauYe+9RzYBpI5E
         yA9A==
X-Forwarded-Encrypted: i=1; AL+hErHTE6XgJ/cs4DUO3+04N5ItTpMgc3AB0v9Ta4Iw5Olln3p8u7+6bT7JcRtELaVvRT/FcZo5wTs9HfBwt/SCyyA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbxw+uE58J/CXzdIIvXF3J349RN1/sVbHqQNCn0iZ4xtmwVWZb
	Wz38xZm9pD8raMYviu1MV8gg6TisLokLRmIFd77jOGTAOjKcAqutsN2S
X-Gm-Gg: AZFdTZd8LvvceRKKKei0VCNkeHLA7SNCH5u1JCIXqhux/mFWsyVy7paw8Hj9GC5NE68
	D1OvLgOT6Cb2myZr37zg9Oi2DWQt/upRahcPuBwNyBwTCYYYLmroVat4Iln3UNOtsKup0b3xLtb
	wfPeWDwPrdIn8srChkdVF6ZQqu8Go8YNFRusCCxKyz0Vjvy7P3MuSsja9/LAycxANAkej74HaPv
	2RY8cgAqpSA37jBpLerYNzVIZzMXACnUn1FgruA1sAlHRUOrB0DNn02UYAyCRT48J/shkIfKWei
	U/VT/18EDMUV+XEzhPBextL69KMeZVVOnRKw9lrzNGBoqAxLS7/udsRmCkLteVTw64Sf0cfA/jF
	sBvs8BOuSv21VH6RksGkUIPU1ydHBNoYdmF7xFFEciJ4zfJmTiwEqU2J15/2FhIAPhpROHqVhd/
	/is/ic6U96ckzmmeldbsOi6Sdl7++Z+MOYPVUnHcocYyxJ12Zimy2Q+GnoPadkiuKs4PoXoNVpF
	2H9WDnt25K9nNXPVfia8CeKcgi8dwTWvweYw/pscSOBNGqsrowNAAxCehbWqFQMirkL0UR9JphF
	Ce6KKR6UHM7/4JGRtNkoI0yOAynjgSe58KqA5MCLcPqE4SsHdc+KG97JlHobeELRjKXk78kA/So
	=
X-Received: by 2002:a05:600c:e551:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bd9e0cc192mr35528365e9.19.1797527487146;
        Thu, 17 Dec 2026 09:11:27 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm231208925e9.3.2026.12.17.09.11.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:26 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:10:52 +0100
Subject: [PATCH v3 02/27] selftests/landlock: Propagate EXPECT failures
 from forked children
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-selftests-refactor-v3-2-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

A failed ASSERT in a forked child calls abort(), so the parent sees
the child die from a signal and the test fails.  A failed EXPECT only
sets _metadata->exit_code, and a child that exits with a fixed status
of 0 hides that failure from the parent.  The child in
trace_fown.deny_scope_fown has this problem.

Exit with _metadata->exit_code in that child.  Do the same in the
audit.log_subdomains_off_fork children.  They only use ASSERT for now,
but this keeps them correct when a check becomes an EXPECT.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/audit_test.c         | 4 ++--
 tools/testing/selftests/landlock/scoped_signal_test.c | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/landlock/audit_test.c b/tools/testing/selftests/landlock/audit_test.c
index 4bea8c880a4d..502a0825d877 100644
--- a/tools/testing/selftests/landlock/audit_test.c
+++ b/tools/testing/selftests/landlock/audit_test.c
@@ -314,7 +314,7 @@ TEST_F(audit, log_subdomains_off_fork)
 		ASSERT_EQ(0, landlock_restrict_self(ruleset_fd, 0));
 		ASSERT_EQ(-1, kill(getppid(), 0));
 		ASSERT_EQ(EPERM, errno);
-		_exit(0);
+		_exit(_metadata->exit_code);
 		return;
 	}
 
@@ -347,7 +347,7 @@ TEST_F(audit, log_subdomains_off_fork)
 		ASSERT_EQ(0, landlock_restrict_self(ruleset_fd, 0));
 		ASSERT_EQ(-1, kill(getppid(), 0));
 		ASSERT_EQ(EPERM, errno);
-		_exit(0);
+		_exit(_metadata->exit_code);
 		return;
 	}
 
diff --git a/tools/testing/selftests/landlock/scoped_signal_test.c b/tools/testing/selftests/landlock/scoped_signal_test.c
index 259cdcc8aa5c..47307dd2e242 100644
--- a/tools/testing/selftests/landlock/scoped_signal_test.c
+++ b/tools/testing/selftests/landlock/scoped_signal_test.c
@@ -1090,7 +1090,7 @@ TEST_F(trace_fown, deny_scope_fown)
 		ASSERT_EQ(1, write(pipe_child[1], ".", 1));
 		EXPECT_EQ(0, close(pipe_child[1]));
 
-		_exit(0);
+		_exit(_metadata->exit_code);
 		return;
 	}
 	EXPECT_EQ(0, close(pipe_parent[0]));

-- 
2.56.1

