Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527512;
	b=NHAsbyODkgrAh0pkw3sAPmbx8r8iPGsgKEGQ3U0fIVJHVM0dKBRRo1/jil7Lyo8noZE4
	 z9cCoPh7hwzhbfXfqelU2uGKSe2PrYFSgKSjXcX9vQmOERLYGwYFLYtBv/foR74SnEwJ4
	 vWALL1Uy1wjCzdDUy5mBa9DHsB7TlF7uwt0bwQeMcBwUI+GZTXClYgFMz1zHwRW8TJNc7
	 Zb3BpLCgs55kBcKJ5YpSpaZm5QQIzyARrYMS0xr/ycYiHjmkcvwIPckfolrsPi44oIS8v
	 z8pFNv5ONdzGWLeP2mS6eHTBucvlk+euEvpPsafEYic+NOTRYpqZxmVU41IbnpVIJSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TGFgciSQPEava3sMj078fH4T39Z0NANgRcuzZO4Z4eg=;
	b=UjWP+iAQoS2FIiG0W4rV1oMnIaqkJ1Ph1zoqaVqOrjGCsJK6Q94EEh+nXaT7rn7lf+K5
	 SkcL+TC58qyPqmm1ZoK9Q7V7ODGjgcij6paHk5tacY2Su5LRZcntD6+ee1wp1agEo+pSi
	 oY7NO6MXUi09sYuuGawCOA720SkYnbN3bHk6VG3Y5gpRmDiqiVOHBUnzD8gI8rshI9U6/
	 R9b1GCez7YoaBft/p2pDluNREQpLt+UrOMFKhizG+fWblyuCme5dvFQ05UjtCR1XlLmqU
	 a+thfo2ITLU8h+cl6NV4Cgnc0dnDFZa+1GEdPQAxwQwQXlv5XvJJPczER6ljMCxtStg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XqArQ9DA;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 419856073648
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 419856073648
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XqArQ9DA
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso630009f8f.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 09:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527510; x=1798132310; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TGFgciSQPEava3sMj078fH4T39Z0NANgRcuzZO4Z4eg=;
        b=XqArQ9DAIK90x3lEpe6VOJyvPFVrJWoBNG93f6ifqi2OnUbUcDxZrRY4ur06mhlvRO
         4m535E0rhd/ZZz2kA/pny52eDRbLihmQPnWYIs3ZoTTD07TIEocnSadHWW8fjmHXA95/
         q/e4g/t0N5/G9946AJyGJnuPlqFgG13EesrVUWyegyF7DFvyV5P/wEoH4XD+jcebAFaf
         6GhODe+Md8Si2tkJq9lBMG475GUSLB8nC6B8ogvCpFCHaFqn+F45or000NUxf75l9GP0
         6tJJX8+fz9U+IH/BvPW+vPzWFgLxfMrvkr+1vqbnA7Qw2Mr78m2harBVLnHFA3zME2uy
         KtFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527510; x=1798132310;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TGFgciSQPEava3sMj078fH4T39Z0NANgRcuzZO4Z4eg=;
        b=1WIU5Ruv8ER8w1GaXVslsDONowJM59oIAqyStZHXMLiFU50N0moqwsu9rQgLqTYdbS
         IM1131362xCYw3VjiqWXEK3dCaWKwp1KpaJj0cWtlNEzVKmD5fCRgEnsVOwSiyvbMWQN
         SLmdQ+r/5tm4LwnSPPaKWm0AIj3ljJd7DY0fVTyLzmrg73qYxDiOifN1aIjNRHwo64Mn
         aTp0h68qUILfp76a6nYUHkULBDBm6rD92kEyw4OK03As//Lae3ySYUkdq5DNOrA4XpIJ
         FyB0ot/fuvFgwvBIAgE/E4Gn9uLzKiPJqxgbXzXaAZBL/obpgy3IlzeJEEGjQi/SQksH
         4eLA==
X-Forwarded-Encrypted: i=1; AL+hErG4KiYkwCtT6c8jazOA27AbdoruvJSjU1+5da2R/Z2xJek3lfVKEXSZ/tYXpuijiOyKExhm02asjeQiVuVkIw4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5wGi7nvEiu+w3fORh2citg+mxGpvuORfGb2tvxyrhqU0UFgLj
	HmbiwsmYCjwCVzkicXcpZ/Tz3Yid8qI5YChkx7ff9AciUnLw3Fy20HUD
X-Gm-Gg: AZFdTZfum2qpXJrQFV456NVjsFMkhcUe3bfOHP4IbQ0RosczsOdvOxGGhFgwrsxFB0a
	CwOJI2tFOVGLAJDgT6B/VCcoqgKYEYAKcc6sW9xeYhqYmkSbxY5Sd0H1KLGvKbWc1ORQQnWc3D2
	NDR531u1QbTnFBctnP39UdAtEdvbtvk7grxIDr/dS/9cORy1ukdmw/CXPwz26hUDRH4GcEmlam5
	WqrtsUOjcSQ6mNEs5c7TJiDRYUvfwaH/fd9p9MPuRoGPAA5br/4uq1UhMN5BMuEwGvrxhBJZZ0p
	KyweQ84QU4u3Q+BQBYibvGCR4LIo1LfepB0+zMNu1mAxu1o2v57zPETHeVTGO9afjUj4tj32Aze
	5bTzpfubsY5EIp7sB47IcQAIXTelyXCzul1FdGVHieoNtI0G08zP496HHaEZ9I+dYTJvf7F+gy6
	hJQ+5X3xuSuMAU+iAU1sCMSR/3msFygP8kxqauGh6r3LVA+5xedxW8UdBpLwo/7shXlq2SyBDKd
	4EB2hyzVYkCpgIo/7jqXSKkhiXPpNO8gsEOb377pcQfvdbfV00TPvFBQOfHeMqKEXW4BIXKldfr
	eljLJnjtXYWQYcJ4BiJyEDMjFFajxSxCx+DDPMqPYJ+qekhea1Cc5Qn8EPZ4JcQTthBbW1+tqnQ
	=
X-Received: by 2002:adf:e014:0:20b0:4c3:c220:c1a0 with SMTP id ffacd0b85a97d-4ec1df51ad8mr3760538f8f.56.1797527510241;
        Thu, 17 Dec 2026 09:11:50 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e5fsm14470656f8f.38.2026.12.17.09.11.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:50 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:05 +0100
Subject: [PATCH v3 15/27] selftests/landlock: Close leaked file descriptors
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
Message-Id: <20261217-selftests-refactor-v3-15-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

Several tests do not close file descriptors they open: the /dev/null FD
in restrict_self_fd and restrict_self_fd_flags, and the parent's ends
of the synchronization pipes in various ptrace, audit, signal and
abstract UNIX socket tests.

Close them once they are not needed anymore.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/audit_test.c                |  2 ++
 tools/testing/selftests/landlock/base_test.c                 |  4 ++++
 tools/testing/selftests/landlock/ptrace_test.c               |  4 ++++
 tools/testing/selftests/landlock/scoped_abstract_unix_test.c | 10 ++++++++++
 tools/testing/selftests/landlock/scoped_signal_test.c        |  1 +
 5 files changed, 21 insertions(+)

diff --git a/tools/testing/selftests/landlock/audit_test.c b/tools/testing/selftests/landlock/audit_test.c
index 325fbb9ca297..b38d0c5d5869 100644
--- a/tools/testing/selftests/landlock/audit_test.c
+++ b/tools/testing/selftests/landlock/audit_test.c
@@ -977,6 +977,8 @@ TEST_F(audit_exec, signal_and_open)
 
 	/* Waits for the child to terminate. */
 	EXPECT_EQ(1, write(pipe_parent[1], ".", 1));
+	EXPECT_EQ(0, close(pipe_parent[1]));
+	EXPECT_EQ(0, close(pipe_child[0]));
 	ASSERT_EQ(child, waitpid(child, &status, 0));
 	ASSERT_EQ(1, WIFEXITED(status));
 	ASSERT_EQ(0, WEXITSTATUS(status));
diff --git a/tools/testing/selftests/landlock/base_test.c b/tools/testing/selftests/landlock/base_test.c
index 0bf8632b725f..a6d355807dab 100644
--- a/tools/testing/selftests/landlock/base_test.c
+++ b/tools/testing/selftests/landlock/base_test.c
@@ -352,6 +352,8 @@ TEST(restrict_self_fd)
 
 	EXPECT_EQ(-1, landlock_restrict_self(fd, 0));
 	EXPECT_EQ(EBADFD, errno);
+
+	EXPECT_EQ(0, close(fd));
 }
 
 TEST(restrict_self_fd_flags)
@@ -373,6 +375,8 @@ TEST(restrict_self_fd_flags)
 	EXPECT_EQ(-1, landlock_restrict_self(
 			      fd, LANDLOCK_RESTRICT_SELF_NO_NEW_PRIVS));
 	EXPECT_EQ(EBADFD, errno);
+
+	EXPECT_EQ(0, close(fd));
 }
 
 TEST(restrict_self_flags)
diff --git a/tools/testing/selftests/landlock/ptrace_test.c b/tools/testing/selftests/landlock/ptrace_test.c
index eb36d4d1ceaf..4fd2b440aa45 100644
--- a/tools/testing/selftests/landlock/ptrace_test.c
+++ b/tools/testing/selftests/landlock/ptrace_test.c
@@ -288,6 +288,8 @@ TEST_F(scoped_domains, trace)
 
 	/* Signals that the parent PTRACE_ATTACH test is done. */
 	ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
+	EXPECT_EQ(0, close(pipe_parent[1]));
+	EXPECT_EQ(0, close(pipe_child[0]));
 	ASSERT_EQ(child, waitpid(child, &status, 0));
 
 	if (WIFSIGNALED(status) || !WIFEXITED(status) ||
@@ -422,6 +424,8 @@ TEST_F(audit, trace)
 
 	/* Signals that the parent PTRACE_ATTACH test is done. */
 	ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
+	EXPECT_EQ(0, close(pipe_parent[1]));
+	EXPECT_EQ(0, close(pipe_child[0]));
 	ASSERT_EQ(child, waitpid(child, &status, 0));
 	if (WIFSIGNALED(status) || !WIFEXITED(status) ||
 	    WEXITSTATUS(status) != EXIT_SUCCESS)
diff --git a/tools/testing/selftests/landlock/scoped_abstract_unix_test.c b/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
index 67fcc3380238..df41da5f2ab0 100644
--- a/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
+++ b/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
@@ -156,6 +156,7 @@ TEST_F(scoped_domains, connect_to_parent)
 
 	/* Signals to child that the parent is listening. */
 	ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
+	EXPECT_EQ(0, close(pipe_parent[1]));
 
 	ASSERT_EQ(child, waitpid(child, &status, 0));
 	EXPECT_EQ(0, close(stream_server));
@@ -263,6 +264,8 @@ TEST_F(scoped_domains, connect_to_child)
 		EXPECT_EQ(EPERM, errno_dgram);
 	}
 	ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
+	EXPECT_EQ(0, close(pipe_parent[1]));
+	EXPECT_EQ(0, close(pipe_child[0]));
 	EXPECT_EQ(0, close(stream_client));
 	EXPECT_EQ(0, close(dgram_client));
 
@@ -433,6 +436,8 @@ TEST_F(scoped_audit, connect_to_child)
 	EXPECT_EQ(0, records.access);
 
 	ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
+	EXPECT_EQ(0, close(pipe_parent[1]));
+	EXPECT_EQ(0, close(pipe_child[0]));
 	EXPECT_EQ(0, close(dgram_client));
 
 	ASSERT_EQ(child, waitpid(child, &status, 0));
@@ -637,6 +642,7 @@ TEST_F(scoped_vs_unscoped, unix_scoping)
 	ASSERT_EQ(0, listen(stream_server_parent, backlog));
 
 	ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
+	EXPECT_EQ(0, close(pipe_parent[1]));
 	ASSERT_EQ(child, waitpid(child, &status, 0));
 	EXPECT_EQ(0, close(stream_server_parent));
 	EXPECT_EQ(0, close(dgram_server_parent));
@@ -779,6 +785,7 @@ TEST_F(outside_socket, socket_with_different_domain)
 	} else {
 		server_socket = socket(AF_UNIX, variant->type, 0);
 	}
+	EXPECT_EQ(0, close(pipe_child[0]));
 	ASSERT_LE(0, server_socket);
 
 	/* Server always has a domain. */
@@ -791,6 +798,7 @@ TEST_F(outside_socket, socket_with_different_domain)
 
 	/* Signals to child that the parent is listening. */
 	ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
+	EXPECT_EQ(0, close(pipe_parent[1]));
 
 	ASSERT_EQ(child, waitpid(child, &status, 0));
 	EXPECT_EQ(0, close(server_socket));
@@ -1139,6 +1147,8 @@ TEST(datagram_sockets)
 	 */
 	ASSERT_EQ(1, read(pipe_child[0], &buf, 1));
 	ASSERT_EQ(1, recv(server_conn_socket, &buf, 1, 0));
+	EXPECT_EQ(0, close(pipe_parent[1]));
+	EXPECT_EQ(0, close(pipe_child[0]));
 
 	/* Waits for all tests to finish. */
 	ASSERT_EQ(child, waitpid(child, &status, 0));
diff --git a/tools/testing/selftests/landlock/scoped_signal_test.c b/tools/testing/selftests/landlock/scoped_signal_test.c
index 47307dd2e242..0f88a6af9c72 100644
--- a/tools/testing/selftests/landlock/scoped_signal_test.c
+++ b/tools/testing/selftests/landlock/scoped_signal_test.c
@@ -1120,6 +1120,7 @@ TEST_F(trace_fown, deny_scope_fown)
 	ASSERT_EQ(0, fcntl(recv_socket, F_SETOWN, child));
 
 	ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
+	EXPECT_EQ(0, close(pipe_parent[1]));
 
 	/* Waits for the child to send MSG_OOB. */
 	ASSERT_EQ(1, read(pipe_child[0], &buffer_parent, 1));

-- 
2.56.1

