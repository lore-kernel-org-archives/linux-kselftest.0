Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797671894;
	b=YDI5WollXKqe93fczHD+/1uPZrYWDkrEimIVJhDnSifo6WuDRvdISztpaXCsxmEtVmZm
	 YRt0NhsfZvNWU+3t7Lseq+si8qNqPTZ85iT9mY9nwedlWpO+KY6ABkf/T8sqF/YeOyhYL
	 AQv2U6SOJBJBM19gWMOWc6c9J7zSo/fbdLxLEtU4Mr4+bvGP6Ay7nSXP3FvOpco7JHF65
	 F+zI1Ny4jDaLFBFIotNNAz3psAnQTuJGUOj2Wei3Wrv5zsNplaHIssVreX9WUDnNR9D+o
	 1tcEBX/QNolKSZAO2s/R+7DQJSyUt3LXMhkCONvPCESovJpShebdSMO7Jvhtu9HON8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671894;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=t5RM9tBOev4dEongAE69A8YDFgi9KbbvN+Ae02itY8g=;
	b=jJc/gbx6YbaI9NAxLGk6uXhharSi++UaK43Cem/gQAp2JKMWYLA/4UlIBYqlPDuW1zsJ
	 Q5ZMvBtlXhE3Wy10TdGRKEPyznPtI/w1iQuR1JSKlXO1RrLvyb3HgHCYSmXqZghAgnWMo
	 1J7zW/tU4PZaXyUaO22h4kvDxbaqBB5X0OhZ7Ua2+MTut4fcUP6a1JkxlYurncBMgwW4e
	 FLiMOB7Iq7aY0DprgwC83f7Ci44IH4EPYMOGRCbW8lS/AiIcGY2wgMEnw09OduyT0v8TC
	 TRrQs0KOg0HCeuqND8YFXP85f3utLKbTQvNCi24VoOTXONknltR6xiYpxYMvIGpxTRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b="ft/j5zTn";
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F3C606A334;
	Sat, 19 Dec 2026 09:18:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17F3C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=ft/j5zTn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797671885;
	bh=zgfiFHSX8RO6LXhkxr0e2+JpUux3IKtIaiLQjv1kJ1M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=ft/j5zTn3RHqv44Y4x2ICPpqLM3iWcPEnIxDFdhklJu6HKKeBf1KMs+wLgqaiUoKL
	 YFcSytQGm780zvCfe+tnF71sw+xrMwkDzTC913fC0RqArESY7e5iUsNmEFhWUcZ7uP
	 3shlatQ5Y4J35BQVevF+tPl2SrW8rF9UW30FyRcM=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Sat, 19 Dec 2026 10:17:42 +0100
Subject: [PATCH v2 4/5] selftests: vDSO: vdso_test_abi: Handle unavailable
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
Message-Id: <20261219-vdso-selftests-alarmtimer-v2-4-294747da23f0@weissschuh.net>
References: <20261219-vdso-selftests-alarmtimer-v2-0-294747da23f0@weissschuh.net>
In-Reply-To: <20261219-vdso-selftests-alarmtimer-v2-0-294747da23f0@weissschuh.net>
To: Andy Lutomirski <luto@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Mark Brown <broonie@kernel.org>, Andrey Zakharov <dedemorow@gmail.com>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797671884; l=1734;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=zgfiFHSX8RO6LXhkxr0e2+JpUux3IKtIaiLQjv1kJ1M=;
 b=QFbf3lFqGn+39JeamPtzaBPz48XhyPHSn3eipM+dcsB4koUpkF319M6VanCbVZLts1AKdwpTO
 Dppr/3iZ+UlDq9nkBAxZ3qa9wt9+XYnKe6lNHWwZ6hmySR2d2MDCZxx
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
index 4c8ff499e6bb..8f6d9997398d 100644
--- a/tools/testing/selftests/vDSO/vdso_test_abi.c
+++ b/tools/testing/selftests/vDSO/vdso_test_abi.c
@@ -196,10 +196,10 @@ static void vdso_test_clock_getres(clockid_t clk_id)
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
@@ -224,10 +224,10 @@ static void vdso_test_clock_getres_time64(clockid_t clk_id)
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

