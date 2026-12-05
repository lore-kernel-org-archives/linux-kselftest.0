Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481276;
	b=ICjOEud9MjCjwwfFz3hCBEdDvrUVPkKWwqX9jBWEQNrqi4EmTTgWai61fj7AzQUgixKJ
	 baBpNvDj+4HQB1CdJy+AI7T6f2tH7NXXxyeM5kJdXsHJd0q11/D5BdbJgiYqnieEGZDHl
	 ZS3JWvIK9kxpGTQHNIBEmgPSG2vhtO8mNC/nmBduWlRLw+V7QL1pRjb0+tresDPOmv9SC
	 l6YfG1NszndxMc4GKqFEtKql3CYsH7+TSWMjmHXFqzehdhoW3FUA8gqVJVV5MUhB4dMhc
	 kXTx0g3oxNIGSWKeRkxNndixrgLGezlCn6huAjx2W89MLblgJ5aU97KDSJNvH5GVtKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481276;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uPWZq2ZlrCDcbxZFCfS0o4P94uWLJQbdAzmi2UZ4yzQ=;
	b=QaCwspoevnVwNH5RRIHxzGW91FpgGFWZNuTR61z6XXiH2k5j6oqRxlaAi9oktwBaAXu+
	 6CON4HTyrFUvEqWHFf/vdNoLiMa4ez/z4sAxg9+9GwhMMOZXzfPLVZccLQMhxk+MNSZ6N
	 xKZ3QtcSwbU1ISPf7b1XiDBsEkXrW2hlEjyJRbS/Q5z6VdF2V05ADX/vxX+CTcYkPuK2F
	 XxH6OK0AFOntqnt5GjgLVbRtKeN3i2PgWObgkZ76thIMlucP6YQ4W3JxlrnWnit2g86IU
	 gsmYTTKaJs24tSD9L1yagsNQ0Wuv5zOKgwNZ1RBB1HTJva5xB9Agl8Kvm9ApANRooow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=AWQa+ijX;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE8EE606A332;
	Sat,  5 Dec 2026 14:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE8EE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=AWQa+ijX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1796481273;
	bh=jJachvAcknJMUCEmNa+NkPQs+rf3IHVWzNHK0FZfwa8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=AWQa+ijX92NiyE7Z86KkqBblvArGrLnB/zSPP69Ihw8GOZFZ3rlFFDlE3WlqPRJbS
	 DCaq9jdsUDsrswjaNQbel1+pGjAcrnvMRi3WC/8Xj+E59ezHEWw55C6TWkE9XQcs7m
	 5hbq4crryHAI6HRpCk6GIQ36ND5gJVt1os3HzgNU=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Sat, 05 Dec 2026 15:34:31 +0100
Subject: [PATCH 4/5] selftests: vDSO: vdso_test_abi: Handle unavailable
 alarmclocks in clock_getres()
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
Message-Id: <20261205-vdso-selftests-alarmtimer-v1-4-da2313f7e6b3@weissschuh.net>
References: <20261205-vdso-selftests-alarmtimer-v1-0-da2313f7e6b3@weissschuh.net>
In-Reply-To: <20261205-vdso-selftests-alarmtimer-v1-0-da2313f7e6b3@weissschuh.net>
To: Andy Lutomirski <luto@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Mark Brown <broonie@kernel.org>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796481273; l=1734;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=jJachvAcknJMUCEmNa+NkPQs+rf3IHVWzNHK0FZfwa8=;
 b=v1b/756LDkm3VkqDG9QDJyPir5bfO0y88t9oXRYnErBo/LwV1EMCIhw1LEI+A46pp/sgpvEL8
 Pshh5htTqTrACTCbqCHw/wEV0yrOcO7OuG8RlPyzLCpedTUrf1wnvJ+
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

An unavailable alarmclock will return EINVAL. Use the test result helper
to skip the tests in this case.

Fixes: befb4225588c ("selftests: vDSO: vdso_test_abi: Also test ALARM clocks")
Reported-by: Mark Brown <broonie@kernel.org>
Closes: https://lore.kernel.org/lkml/d786c1fc-b987-456f-8de2-a28e3f1df8e0@sirena.org.uk/
Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
 tools/testing/selftests/vDSO/vdso_test_abi.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/tools/testing/selftests/vDSO/vdso_test_abi.c b/tools/testing/selftests/vDSO/vdso_test_abi.c
index 7c0f79f64733..02e8436a8ed2 100644
--- a/tools/testing/selftests/vDSO/vdso_test_abi.c
+++ b/tools/testing/selftests/vDSO/vdso_test_abi.c
@@ -195,10 +195,10 @@ static void vdso_test_clock_getres(clockid_t clk_id)
 			       (long long)ts.tv_sec, (long long)ts.tv_nsec);
 		ksft_test_result_pass("%s %s\n", name[3],
 				      vdso_clock_name[clk_id]);
-	} else {
-		ksft_test_result_fail("%s %s\n", name[3],
-				      vdso_clock_name[clk_id]);
+		return;
 	}
+
+	vdso_test_fail_skip(name[3], clk_id, vdso_clock_name[clk_id], ret);
 }
 
 #ifdef __NR_clock_getres_time64
@@ -223,10 +223,10 @@ static void vdso_test_clock_getres_time64(clockid_t clk_id)
 			       (long long)ts.tv_sec, (long long)ts.tv_nsec);
 		ksft_test_result_pass("%s %s\n", name[7],
 				      vdso_clock_name[clk_id]);
-	} else {
-		ksft_test_result_fail("%s %s\n", name[7],
-				      vdso_clock_name[clk_id]);
+		return;
 	}
+
+	vdso_test_fail_skip(name[7], clk_id, vdso_clock_name[clk_id], ret);
 }
 #else /* !__NR_clock_getres_time64 */
 static void vdso_test_clock_getres_time64(clockid_t clk_id)

-- 
2.56.1

