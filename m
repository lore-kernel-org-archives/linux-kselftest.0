Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798260414;
	b=ylqFv2vtJ7iqjQLtunwFqCp6lJ9G0HYZ6Ac25q97vQlD0Yitz07uFgJADZppMLSEHBu4
	 q3+GZLD6ZVAgNNg/6SCyVA2ii7adJQB7XFgUEZ/wBDcxY28kTdiem4mcldjRQyiMAfpko
	 EEzbki39yzl/qtI0htbJajgN+pUm6iehUWAYjz5t1mAwz8U7ab736wltjQXnREnhKOEH7
	 Xr4dvYWGm8fa6QF2ytpkL1c6oBJ36gv87C6C0xcO5H4nq+WlGZwPvO7CXRbgyRfAhARVL
	 KGk/BYVj8g41p90UTgM0VWaXDdOZmXEz/aAXgrJ0e2pP3yA8OsSABfnGD5YKyzo9xGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798260414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f5xmua+gcQj4WkTrKQZTsHAPut6AIOiYE6z9Kl7SqR4=;
	b=zKfQOif5mNMJLjVtgincLsXswTdbm+KGkiNmi6m0CFgV/9pkDOYEZdhSgFGZptsEYrgf
	 h4ykZaZcTa6F0bYBzn49uGOZI1BdqLHOLURWurhFghjCZXCS6eGsMPBAEhfzMSZnXdEOX
	 mfyLaj3GUv90MgwZ1SwXQxpiqUTTcPQ9WiGisQAiWTaTPIWxbbBbKQGXI77GJK4OKagAq
	 +TT4ecGHv0WSRT93cGodz1mMFQYEd7D5XMEzx0lreOYFLjneHC6wIWnG8/gfl5mqoKI3e
	 d2fS0usYTOOurrKR/FpzrG9QS9xcn53+7Xhmla/5FBs2+wZqQm+OKPM6AO7bxhBeLzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wX0LKGra;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC22606A31F
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 04:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EC22606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wX0LKGra
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38abd922fc3so5962163eec.0
        for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 20:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798260413; x=1798865213; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f5xmua+gcQj4WkTrKQZTsHAPut6AIOiYE6z9Kl7SqR4=;
        b=wX0LKGraaz4lO15wRSWRqJFybG4+qEi4C6RJABVlSG3jWeVcIeJJANTWk1r172e1kI
         R296+PSx8RwJQmZNci7mfCCoqOlo2AROepjIxr7MuXapjlwIw6u8paUSNX7bRAQP5Cub
         KmFkFUTk6WaLQVgY5Nd6quZe92IkZvBcBIlIiywAo6Qg3BC10vLyJSotY4Zw4J6tVYJi
         nk9Zj4VrtvoIhIsik+N6MIF1/Fm+Hou0VR3V6H66qZwQBtCEx4pSL6J2gkExcCbcOTfN
         WQMjRx3SPuyUkWtRicXcEYsgeGvPidsWb1uvezEEV5pNKySorOqU4tiPoczhwqZuZBze
         /MEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798260413; x=1798865213;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f5xmua+gcQj4WkTrKQZTsHAPut6AIOiYE6z9Kl7SqR4=;
        b=uyP+M4npFqzJptfFgyRjYz8oAxibjIRKIiDGRl0l2lBEfqKVALwy0d8mLIRRabE8e2
         TQcwX5k9EwtElRHh4BM5mQE7O8lc5X3dZJGEIpMdZgKkUa6MX+EZrMoSGpd9R7QoB4GF
         bycrkJKxQY/ULb3YKoOPlNdiBy8OuthXByiMmYorf+yEcKwNpgiB4d944HqWg/E15IYd
         678AJcxFuClghkKMhstrS+8fo++gudru16TGaL8D0fJfKh2MzhUPGVYwEVXzjMEn4lfI
         8eQYPLAfhiabJgVm3TuxP41EiYfO8LnjvZsuGtKLqHNiSIfnjatSwkTgkEnkjBcd6/X1
         rtSA==
X-Forwarded-Encrypted: i=1; AL+hErFnIbduV+CVuLzLqlYGNP4uglyG2Mg1iy1HmbIPpQFETpixAzmsj6d1TmnMxLCCiw3j1KRIBMY/pNqdyem9KzU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDCwFKQb2FTs/Z/N/qRQ8kF6E6lz1WOCNfpOvLy5ovMFRyXnUe
	vIykXtipPO44N5wRsQy1Vymnz8R7v3Xt12xj8F1p1OmSuOdXfSZWQh0X
X-Gm-Gg: AZFdTZeW8iB6k/oATYt7YHuj+O1SCXraHMwiyn/o+cYMhoZ4iO+RaLeTHOi8btyI1ng
	NsPnRbTxu8aBG0/zAap+kcxL/pfN+575rv3tBGdmNSv7sB+PF+GJjX04ivkUX5vsE3lKll4/heh
	fQVjU2WaDDQ/MjV8JKv3PPzx/9q3SNMeOIeB2rXZnb9Fp9T+n/wtfVZ/qDM9Nh826R0A+jhJIaN
	1NbRe1OVygua98ICj2pG4TEqTmoicZ40MPfAqwzyPIM55tNRx0gO1NnmfdlS7pjNIRCPWjEL8Rs
	oRsrhWl0/OlQVHN7tjTIj+KPlhtGNaBYWtoSXEHijMCrR6h291wvugjOGVztQCMQ8rEEmwQNJxn
	v7ts4MPs8FMyafit6S6+GwLruvFE09dIpAcmiXfHecB6QSHPWr6+PChdqpsDGChmTkxZuLopL0c
	Usnsy7TZzw+Vcu7w46lBezD7G7/w4Hi0Eu72DRLf3CrcK28Uii88tybKGFMEaTt4RKmb+djM/vo
	skjw0pM+vJrx9Gue9q1JALAO+HecbM25iAHzlhz+//EBHC97/7aAhxUTgvZjgrlO0t0uzXj1HYq
	XxG8GG4jzmopbI92UZ8BhaDHuNRRuqgSiFsy43M/pgHaWMaMaaGMU2I70ItcSaNPqrTTULK68xR
	6QmtndUUY1LQ=
X-Received: by 2002:a05:7300:2d07:b0:38d:1698:8bd7 with SMTP id 5a478bee46e88-38d16989053mr12776170eec.23.1798260412861;
        Fri, 25 Dec 2026 20:46:52 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm14026342eec.13.2026.12.25.20.46.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 20:46:52 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Cc: brauner@kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] selftests/core: test F_DUPFD_QUERY with a closed descriptor
Date: Sat, 26 Dec 2026 04:46:48 +0000
Message-ID: <20261226044648.75629-1-xqjun0315@gmail.com>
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

Before commit 2714b0d1f369 ("fcntl: make F_DUPFD_QUERY associative"),
F_DUPFD_QUERY returned zero if the second descriptor was closed. This
was indistinguishable from comparing two valid descriptors referring
to different open file descriptions.

Check that a duplicate compares equal, then close it and require EBADF
with the closed descriptor in either argument position. Use the initial
comparison to skip the test on kernels without F_DUPFD_QUERY.

Made with an AI coding assistant, reviewed by the submitter.

Link: https://lore.kernel.org/r/20241008-duften-formel-251f967602d5@brauner
Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
All 23 close_range_test cases passed on x86-64 under QEMU on mainline
(19ccdec18fd3) and linux-next (742bc5bf1c12).

With only 2714b0d1f369 reverted on mainline, the same binary passed
the 22 existing tests. The new test failed because fcntl() returned 0
instead of -1 with the closed descriptor as the second fd.

 .../testing/selftests/core/close_range_test.c | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/tools/testing/selftests/core/close_range_test.c b/tools/testing/selftests/core/close_range_test.c
index 20ecb65e5..b40ece283 100644
--- a/tools/testing/selftests/core/close_range_test.c
+++ b/tools/testing/selftests/core/close_range_test.c
@@ -1579,6 +1579,29 @@ TEST(close_range_bitmap_corruption)
 	EXPECT_EQ(0, WEXITSTATUS(status));
 }
 
+TEST(fcntl_dupfd_query_closed)
+{
+	int fd, copy, ret;
+
+	fd = open(".", O_RDONLY | O_DIRECTORY);
+	ASSERT_GE(fd, 0);
+	copy = dup(fd);
+	ASSERT_GE(copy, 0);
+
+	ret = fcntl(fd, F_DUPFD_QUERY, copy);
+	if (ret < 0 && errno == EINVAL)
+		SKIP(return, "F_DUPFD_QUERY is not supported");
+	ASSERT_EQ(1, ret);
+	ASSERT_EQ(0, close(copy));
+
+	/* A closed descriptor is an error in either argument position. */
+	ASSERT_EQ(-1, fcntl(fd, F_DUPFD_QUERY, copy));
+	EXPECT_EQ(EBADF, errno);
+	ASSERT_EQ(-1, fcntl(copy, F_DUPFD_QUERY, fd));
+	EXPECT_EQ(EBADF, errno);
+	close(fd);
+}
+
 TEST(fcntl_created)
 {
 	for (int i = 0; i < 101; i++) {
-- 
2.47.3

