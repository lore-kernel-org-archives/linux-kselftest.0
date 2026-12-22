Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962612;
	b=l0ugRLdaVU6nMoA8/e5HRTxKUqB+Tn5J57UihfEw7p9YbcRXzihw11O/q7u7OL9n6ATk
	 JL51i4PdNE01ds561AuFXJ1ZTxvO2N/zmhur+4uh7Df+d0o/dM21NiCKpC+yUH4+EZA8K
	 jDSeRGjgiBHR+ForBuneKCIK5+y/+T4QjonPiSB9zfowjLXxGWh4f7xP+B8Cdc3oG8hv6
	 0eCvlj0HFXl7k1MzilCBHvd9/uF1+UyjsFicqQQ3QXHBZWL9PFOSR1OogCSsGh5fJedYw
	 nKbo2cgZ5YOlt80Rna/7gHIF2o++LX+bj9lQR08Iwzm4xfZl+Db/GH+4J16oTxkddxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rgZvFYYUXl48I4fywbpeaaAh4iWJwOdOCW5kQSS/Igg=;
	b=Vgo9QVq1cUaxZRrrzKoK7f8AADTRcQOZbhbI2jgO3v1F3Sdj5V+vK9XW5KQifbNAaHv0
	 JKQ7BvZPJgDSel3ONemP4w9LhfoS27qRiHKQ3Ttcug3vP1zWSWruufNB0doGfD6GJGNIh
	 lRjTux80ode8qG8de9BpCZC8PWDxLe3YlSaraPfj/sA3fRezbu3QuQSAn+LRyMwrg0BsF
	 X3nbvCXbPpWGChiLruWjgOcvBJqtvWkqnEhDTaIn5bdjYyjy3u16XA0r5TS/AwBgSf5Nz
	 /Bq1V1N+UN04Vs/sg7TnRosQZwUbt3D3WTodE3oKDbMzkxb33+G/P4phO7XQvNIAGOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=juQo4cUC;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE09360A262A
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 18:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE09360A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=juQo4cUC
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso8509415e9.1
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 10:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962610; x=1798567410; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rgZvFYYUXl48I4fywbpeaaAh4iWJwOdOCW5kQSS/Igg=;
        b=juQo4cUCuLCSQ67fKCrtkv5mUWGBBAuk+ZaOvYUhqrCqGxh3hulBuAgmNxDKZg7l2/
         GTzBaYbAIyWb1/32XOCDN8IjLVqjHO6Dze7tGEKWwRhfbQZg74cdXGx/nBH2aPsxFsK3
         DlPB9oAdEO06w3pWU8heJJS9gZU8SVGFo8Hi5jQKbSYsVMZmZ0WJqtUQdIGzc4YVGZSV
         R9WHjtNctdO0q6Hp493rRnIoSrRgzr9HURyhEp41woPk00z/B28g9H5SNBTTjTtI71CO
         Wm6g0GyH1Fia12uBZx2cSOlghwaqfQWneObvf88nkGpQ6ApXRI7nC7pBLwy9WXU8wEuQ
         61tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962610; x=1798567410;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgZvFYYUXl48I4fywbpeaaAh4iWJwOdOCW5kQSS/Igg=;
        b=2zXN77mZF1ofUhYgKoQmhFNDsPbNggxzi59VFQQCa9GvBCycvwDht0uOS2YcFPSxAv
         /mbKc1KrNGJsbgRQf4dxG4RRmsePK5dB1EiOEXZS07PxOG6PRRCTtEq+4xNuOLAh260y
         1HujGjvAQ/fragi57TI0D8rkr4jrUcuxz+jXWjXgRvU9Y1FFpLixsjWH9Lp2lNrDrngB
         2/nW28Cm4XAMxm4XjShe6bxgdiAXxclfIghuHuDCJN0g2UeoLH2C8T2rt84cC4tcjDh8
         EhCXRqe/NMJHCyZx+LAJCoECG/pd2cVySpDLHdtfZjMgTAzhxuYi5X/0pszOHQW5kNZw
         x8GQ==
X-Forwarded-Encrypted: i=1; AL+hErH7x0CTzht+3wXguE3Yk69RIfIr6ydBKNgnD5p2UdT/6GCbg6uZOHpk6ZAxeQWse9KfJwDFjmCYijM6+cY9+PE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzXWGE0O2aF1BrPNNxnDm2/hkddEv902fT3J0SoYOJ9m+UgSDJ
	jPBBtY5jmslLMWBQDQllBovIWkjmAFdsyBZ7uYbtJ58PhtHxV7BDqh6G
X-Gm-Gg: AZFdTZdTEXyTfMNyoZr2w9ORz+oZTFKm6hffxwDr4H4PzKp3QCmENlgSdcANa7fqqAk
	UHhAQBzTvmMrk/4Twa8JAkGOwrBxwHNg5gaayAAhkt9CyIpGLXtQxIjR54fO3LEF6zdKPgtgINO
	u89dCGNsIrARj8DqlE5H8YBgrQzo8oQ2e3iuPtUg8FHn+58+88WWOZRsm89MdeH3rQ3La52gHja
	fRPl6pz7tcQXHs+D0p0UG/VjcTwYAbSvaD4jw4iIWLuzn12SyzlbI/KDrVIujmej+mDgAux27//
	8Mnr+tTgqLoTA4/MOneCSGZFjztiwKWoVQujS7JMFadnaE9yG4nxYd9+1Q9U0rly1IOfPlltCBA
	kLU34hRm6ASiSsBkhQ2w8MX7J8r8H3vy1KcqtBPHZH0SGHtA2qGWX32kf5MUVoaZJ+j9BtmHW4B
	ESbHUMjS7PawD8kiHtJ3oe8SYt42K0FU+KiyHYi4jrGcAv0na7i1RKlQQ2oSdIbWoxoVsxiSjRT
	i1caDLulT7C/ZqEMzLJ1UQuSPXyD2cptW05l4wV2HEtwXrQAJ3SGX7rfbYhIzR5PJwRl28PIU2u
	g8gSAO8PsFO2efDmNMiY5VSllxRC4d2xm1HjYkGVj/fb34sIXCM+Rf2nJco3Rn+LHYLU8177EBc
	=
X-Received: by 2002:a05:600c:4e45:b0:4bd:c09f:8d76 with SMTP id 5b1f17b1804b1-4bdcf8d6febmr57941845e9.24.1797962609779;
        Tue, 22 Dec 2026 10:03:29 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm259270375e9.9.2026.12.22.10.03.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:03:29 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Tue, 22 Dec 2026 19:03:09 +0100
Subject: [PATCH v4 4/7] selftests/landlock: Assert waitpid() and
 WIFEXITED() before checking exit status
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
Message-Id: <20261222-selftests-refactor-v4-4-b1eced66ad41@gmail.com>
References: <20261222-selftests-refactor-v4-0-b1eced66ad41@gmail.com>
In-Reply-To: <20261222-selftests-refactor-v4-0-b1eced66ad41@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>, Christian Brauner <brauner@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

WEXITSTATUS() is only meaningful if WIFEXITED() was true (see
wait(2)).  Check WIFEXITED() with ASSERT, as most tests already do, so
that a signaled child does not also produce a misleading exit status
failure.

For the same reason, check with ASSERT that waitpid() returned the
child's PID before looking at the status.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/base_test.c |  4 ++--
 tools/testing/selftests/landlock/fs_test.c   | 14 +++++++-------
 tools/testing/selftests/landlock/net_test.c  | 28 ++++++++++++++--------------
 3 files changed, 23 insertions(+), 23 deletions(-)

diff --git a/tools/testing/selftests/landlock/base_test.c b/tools/testing/selftests/landlock/base_test.c
index b1a729b94e7b..148de98a4a54 100644
--- a/tools/testing/selftests/landlock/base_test.c
+++ b/tools/testing/selftests/landlock/base_test.c
@@ -636,8 +636,8 @@ TEST(cred_transfer)
 		return;
 	}
 
-	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child, waitpid(child, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/* Re-checks ruleset enforcement. */
diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/selftests/landlock/fs_test.c
index 857210c6e300..3c3ca8162976 100644
--- a/tools/testing/selftests/landlock/fs_test.c
+++ b/tools/testing/selftests/landlock/fs_test.c
@@ -4695,7 +4695,7 @@ static void test_connect_to_parent(struct __test_metadata *const _metadata,
 
 	/* Wait for child. */
 	ASSERT_EQ(child_pid, waitpid(child_pid, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/* Clean up. */
@@ -4794,7 +4794,7 @@ static void test_connect_to_child(struct __test_metadata *const _metadata,
 
 	/* Wait for child. */
 	ASSERT_EQ(child_pid, waitpid(child_pid, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 }
 
@@ -5463,8 +5463,8 @@ TEST_F_FORK(layout1_bind, path_disconnected_rename)
 		return;
 	}
 
-	EXPECT_EQ(child_pid, waitpid(child_pid, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child_pid, waitpid(child_pid, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	ASSERT_EQ(0, rename(dir_s4d2, dir_s1d3))
@@ -5485,8 +5485,8 @@ TEST_F_FORK(layout1_bind, path_disconnected_rename)
 		return;
 	}
 
-	EXPECT_EQ(child_pid, waitpid(child_pid, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child_pid, waitpid(child_pid, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/*
@@ -8041,7 +8041,7 @@ TEST_F(audit_layout1, resolve_unix)
 	}
 
 	ASSERT_EQ(child_pid, waitpid(child_pid, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	EXPECT_EQ(0, matches_log_fs_extra(_metadata, self->audit_fd,
diff --git a/tools/testing/selftests/landlock/net_test.c b/tools/testing/selftests/landlock/net_test.c
index 51bcb4740dde..24592f965ed5 100644
--- a/tools/testing/selftests/landlock/net_test.c
+++ b/tools/testing/selftests/landlock/net_test.c
@@ -902,8 +902,8 @@ static void test_bind_and_connect(struct __test_metadata *const _metadata,
 		EXPECT_EQ('.', buf);
 	}
 
-	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child, waitpid(child, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/* Closes connection, if any. */
@@ -1273,8 +1273,8 @@ TEST_F(protocol, connect_unspec)
 		ASSERT_LE(0, client_fd);
 	}
 
-	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child, waitpid(child, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/* Closes connection, if any. */
@@ -1372,8 +1372,8 @@ TEST_F(protocol, tcp_fastopen)
 		EXPECT_EQ('A', buf);
 	}
 
-	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child, waitpid(child, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	if (client_fd != bind_fd)
@@ -1527,8 +1527,8 @@ TEST_F(protocol, sendmsg_dgram)
 		EXPECT_EQ(0, close(client_fd));
 		_exit(_metadata->exit_code);
 	}
-	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child, waitpid(child, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/*
@@ -1570,8 +1570,8 @@ TEST_F(protocol, sendmsg_dgram)
 		_exit(_metadata->exit_code);
 		return;
 	}
-	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child, waitpid(child, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/*
@@ -1641,8 +1641,8 @@ TEST_F(protocol, sendmsg_dgram)
 		_exit(_metadata->exit_code);
 		return;
 	}
-	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child, waitpid(child, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/*
@@ -1676,8 +1676,8 @@ TEST_F(protocol, sendmsg_dgram)
 		EXPECT_EQ(0, close(client_fd));
 		_exit(_metadata->exit_code);
 	}
-	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child, waitpid(child, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 }
 

-- 
2.56.1

