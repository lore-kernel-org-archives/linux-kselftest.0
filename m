Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527529;
	b=aOVcfoNBP/2VYDith5lKTOaS6zqt6NZRay/Of0fSkdCfqJ8l1z5JvwtcsRmu2BLbmMwo
	 ebRcodU3UiCLQAJ73Rwrd9HwCHEZ0zCaB22/F2tWSn0jrDeEOv08bhFeTLuV2u9hyHezH
	 z9GwDdL9NjQTNRKnY/fgJoIkbtLB/uKerIhHCZZNpCwtz3Sr3UoEj80YHm1piEaif1DrW
	 gjoVtu0vrlev2K+vYhMGB4ndIYhYe8Bm7LDeYSbP7Lwr/iGR5RjmcZSiTjpVrf5yS1sbp
	 4SWFYrS+UcHGc26DFouQeN/f3Bm8A7faeFPL5xYVkHwvLFqmdCKwAu9vK6XBlCDp1Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=JCNUow5jX5Kmb4hC5sB5sFZPSWHM2kXqbwYCHXceO18=;
	b=XJkxqL1PF+MijeTydbeNs3GksqWYPpfMxITU26VTDEJMd6pLHTeDRfJWxb4YNEdcQ/x5
	 KHMEcTIh3uHRGaAo4mK08/EnnuVQYPD39P++/y8P323gL/79shSPQhK7hWT4c5Fh/WNzs
	 05SE2mF+x/QaxXIDZzRXRE/pLih2TIisBS/Y2sSFXp0uw1AB7jP8B9kNCLxZUwpVQAECu
	 PzSHf44bGld9owf8PErKMEpwrrA8FrCT9yyhQL3fy+NsqqO4PWwOUKYx4nKAaziBspHsj
	 0k00ZITD56AInMq3w34Ed2czG1FGhd7ch8cZ0qlt60o7CGOFATwbjqKpVnH41AVdV4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eursWYbA;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC2C606C0A8
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CC2C606C0A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eursWYbA
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so5330495e9.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 09:12:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527527; x=1798132327; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JCNUow5jX5Kmb4hC5sB5sFZPSWHM2kXqbwYCHXceO18=;
        b=eursWYbA6CfgX6Uv9Loh2UhKJMOnvmvmAX2ypMWWZ7kCbkd+B9WnVMc5MS6Z8SEB/3
         +CZoknvZF+TlL9KZ/k+xLxGH1AhnCAKNzJmRXwBpNMwIEP7J46INgEVIy9A0kyK2N5KY
         q1kPGMbUbCq/n2o3ose6yPO8tMIIWg45yY0dOJ8mBjeu2OvD+N827wlDoCsSdudH0o4I
         ZvDrrhBXAzuVQ0QIPztf4qUZTsOtPEs6hsJaTiMEiqjqKFMzu5Lq1vouFX/pM3yFgnny
         tQRlYYS9rfJE1KvwbhWrbYu9W7JVvFrIa4048WGXmuWFzqSZZR47c0MrEC9UWtwdDn7U
         sMQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527527; x=1798132327;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JCNUow5jX5Kmb4hC5sB5sFZPSWHM2kXqbwYCHXceO18=;
        b=ueNCAB3hLk0fk5vW7jumpS/szsKMUFNifZIoE/TgHfK4Rz/fCc4JBA13UnKguMu6Vf
         8aHAkC6Tyx9R+5rvXecjroz7k0Km8+HjaiUbnMIhpBZuVCeNtNiW3ENCy6VL96P1QVWD
         +uF18D3aAyE1wEtCVKffxFss1M+yrH8pzsqvnMJOZEUPYtJxdvF8+zslL6jZqvrkTKz0
         hCj0psembChUdvYTQwtym/TskNoEU015pwWuAZlYa00Q06Q0cpfIFvaeisUpJbE07g82
         XyKr4KSvxhlQTVagf6+xFTkyic8o/+TNP56KKBmk0DrhK8N8/i1u9Hvu2mp4Nt38Dn1n
         5mYA==
X-Forwarded-Encrypted: i=1; AL+hErGQxaBH07edgZy19+ds8rYN6eWqIwAah+1zdx/m77c9qQ5eQwZdXQooEIZjIBIQjbKQrW8ut9xhn/d8DMAVeyk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfqqgOr6k0rhH51p1XXrGfNBmGle9GeOjJS0tDeUR4tiXqrKSj
	yp35pN2gZ+Zo0+LY8n0akWv9O+aR0NgJljyLdPVD3ODtD7lQ/dPv2EQf
X-Gm-Gg: AZFdTZew7Z2pKaRVKjcZT8H2PIXSWMACAJPvMyYfYcZpODxG1rQwaqDAS8BkWTXtTSy
	Mlwoi1ufM/ibXqKjiUC2fPDuUT5fqQUFxW54T1wfw2HdBox6GrXdBUkomaxVSGSW0ZLwX1mkZw0
	FmiE038BTxuhJyVcX6kwNhZumBcjX/OzHauXnMC7YWwfFVhK7cw8/k3e8vMlPoJVft4P0hfFCnW
	lU9Xik2Ks44IrLPV0eLRRaCQisADXzVGLR/G8f8esVWVrinSqbDMIcGPMgx6VzF2Z803n+XGoFt
	NjT8fJnXdRvuFY5zn/i2xM6ANl+pk90qgb6qDgWD4wP39c79N9D26eYfrza1Y6dCKikcK3Rut4/
	10WqI7Z5gzFvU7qji7sLj6ETjt6wjYTzqmRltl04JyLHTno87i9TuPLSK//6vWtuUV8rVHpFX1E
	+BRu/L5qXodblw/ogtMXWfBGEzGeprGnd8MWOuU6H2kXVZOE4wmAScZ5k347+SqL3GRA5/BezXY
	LRR/gdAG5O/G7YBedstu4UHT+BItUPKff21XCKFbGKX8x9+JI3ArN9mnGY6fUR0egR1YPnIlR40
	/Cu9XnMsvyvhCQzWlZUpa6rGaIQgVbJNseP46mZgQkLl7QCTmx2ssDplqTcbqIwH4D3DizrMYnE
	=
X-Received: by 2002:a05:600c:4f0f:b0:4bd:92fa:2589 with SMTP id 5b1f17b1804b1-4bd9df4daa8mr48172965e9.3.1797527527329;
        Thu, 17 Dec 2026 09:12:07 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm231244205e9.3.2026.12.17.09.12.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:12:07 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:15 +0100
Subject: [PATCH v3 25/27] selftests/landlock: Assert WIFEXITED() before
 checking the exit status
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
Message-Id: <20261217-selftests-refactor-v3-25-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

WEXITSTATUS() is only meaningful if WIFEXITED() was true (see
wait(2)).  Check WIFEXITED() with ASSERT, as most tests already do, so
that a signaled child does not also produce a misleading exit status
failure.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/base_test.c |  2 +-
 tools/testing/selftests/landlock/fs_test.c   | 10 +++++-----
 tools/testing/selftests/landlock/net_test.c  | 14 +++++++-------
 3 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/tools/testing/selftests/landlock/base_test.c b/tools/testing/selftests/landlock/base_test.c
index b1a729b94e7b..4cb30b943aa8 100644
--- a/tools/testing/selftests/landlock/base_test.c
+++ b/tools/testing/selftests/landlock/base_test.c
@@ -637,7 +637,7 @@ TEST(cred_transfer)
 	}
 
 	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/* Re-checks ruleset enforcement. */
diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/selftests/landlock/fs_test.c
index a1d361686de4..7e55b62a653d 100644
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
 
@@ -5464,7 +5464,7 @@ TEST_F_FORK(layout1_bind, path_disconnected_rename)
 	}
 
 	EXPECT_EQ(child_pid, waitpid(child_pid, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	ASSERT_EQ(0, rename(dir_s4d2, dir_s1d3))
@@ -5486,7 +5486,7 @@ TEST_F_FORK(layout1_bind, path_disconnected_rename)
 	}
 
 	EXPECT_EQ(child_pid, waitpid(child_pid, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/*
@@ -8040,7 +8040,7 @@ TEST_F(audit_layout1, resolve_unix)
 	}
 
 	ASSERT_EQ(child_pid, waitpid(child_pid, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	EXPECT_EQ(0, matches_log_fs_extra(_metadata, self->audit_fd,
diff --git a/tools/testing/selftests/landlock/net_test.c b/tools/testing/selftests/landlock/net_test.c
index 51bcb4740dde..e194fd78d8a1 100644
--- a/tools/testing/selftests/landlock/net_test.c
+++ b/tools/testing/selftests/landlock/net_test.c
@@ -903,7 +903,7 @@ static void test_bind_and_connect(struct __test_metadata *const _metadata,
 	}
 
 	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/* Closes connection, if any. */
@@ -1274,7 +1274,7 @@ TEST_F(protocol, connect_unspec)
 	}
 
 	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/* Closes connection, if any. */
@@ -1373,7 +1373,7 @@ TEST_F(protocol, tcp_fastopen)
 	}
 
 	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	if (client_fd != bind_fd)
@@ -1528,7 +1528,7 @@ TEST_F(protocol, sendmsg_dgram)
 		_exit(_metadata->exit_code);
 	}
 	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/*
@@ -1571,7 +1571,7 @@ TEST_F(protocol, sendmsg_dgram)
 		return;
 	}
 	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/*
@@ -1642,7 +1642,7 @@ TEST_F(protocol, sendmsg_dgram)
 		return;
 	}
 	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/*
@@ -1677,7 +1677,7 @@ TEST_F(protocol, sendmsg_dgram)
 		_exit(_metadata->exit_code);
 	}
 	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 }
 

-- 
2.56.1

