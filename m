Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797671894;
	b=KGLZ1Nx6GRqy88qdRryOALIG6iM/LJnguDHv+YhDehMi7zbQahQFvg4akpw74Zh95hhd
	 fs9l9SlPwPDAW+wVYlG7ggGVYNhCU5Q1dSWztj/zfWZFWDS4eFPLioFQkxvpdOVbAnfRc
	 j5TrM6P+75r51/ogFdP+MZUqDQ/wWs8wGGmLNlEqiK7UP0BKh9CfuoCSKpliBK5tDqhi4
	 UT5+Ceojh1Do35kuwykZWoX+rurE62COOalIIclT0zTFIfWhP4Ui15KnrMi3QiijvHgK7
	 3tWToWqNmncc2NfPKujVCFnj+GamVRqm0+HaVKCKbmnJXTey6Q8H2S1av+hTkeDdLDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671894;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6+y7NO3wXkWe1SL+LofbVcWYjTQLR4r4+k8PiffBHQk=;
	b=D8IfYCRw314MMVgdXo61WG4w+vxgjzBCSI0Bbpiu5YMl6TIgRo/mxpm8p8qZVni/yUGX
	 3ZTmCnTGWesZ7oUroya6zyvHTUwNYqxpYUj20R/wc7KznyottacEScpP2jz6PuTZhqHG4
	 N2BV1G0f+2A/muiA6ae/iFg0Ft+vd+kAxKjlrwKkPvn4li7vuY7IUYkLqHnVIGNND52JT
	 UmA2I8l7rtVRP3iVtaxsV/iOOdZZ3Xf9r9Ap2a04qQEzoBhDJ7m7qCvoKtMdZjv8pQVGm
	 Z+KpO/3RK6m/Y5sJL4G4LXcwZSh/FXJLi2734SXBQqZP3+yFPfZJwht26Gsm/SWBypg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=sdiZGqDf;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BCFF606A32F;
	Sat, 19 Dec 2026 09:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BCFF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=sdiZGqDf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797671885;
	bh=g888vSvmLpskITQLU/P45Om8Q2b9rJIu3AE1WlO2MLQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=sdiZGqDfKt2C1J5vepXUn0Neez1tPcMYh6BX+NQfNz+s3+AwIMuyYwLRfTxa7WWgx
	 mr8dQPa/3jm7IiWw3tWGbmXhD1mGWnq9q94R57VreiT6ObPU0itlBp7/qmRhaYI1ks
	 l+rTydBNyc/cBaSmI+4FkkiYynFe8dUnbgmt1B9Q=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Sat, 19 Dec 2026 10:17:40 +0100
Subject: [PATCH v2 2/5] selftests: vDSO: vdso_test_abi: Handle unavailable
 alarmclocks in clock_gettime64()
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
Message-Id: <20261219-vdso-selftests-alarmtimer-v2-2-294747da23f0@weissschuh.net>
References: <20261219-vdso-selftests-alarmtimer-v2-0-294747da23f0@weissschuh.net>
In-Reply-To: <20261219-vdso-selftests-alarmtimer-v2-0-294747da23f0@weissschuh.net>
To: Andy Lutomirski <luto@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Mark Brown <broonie@kernel.org>, Andrey Zakharov <dedemorow@gmail.com>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797671884; l=1097;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=g888vSvmLpskITQLU/P45Om8Q2b9rJIu3AE1WlO2MLQ=;
 b=A2H3HOk9+cJEtC04XJHOs5PHi3S56Uyt6Kj8iWNInRPOy7E4Ai2SMh0fzYnRhrsqiOsi+RAWM
 dr9XnRe3u1QAZzlrSzP91Teug5IBvp0sbh6yYVk8/GO9dlTQo3esP6G
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

An unavailable alarmclock will return EINVAL. Use the test result helper
to skip the test in this case.

Fixes: befb4225588c ("selftests: vDSO: vdso_test_abi: Also test ALARM clocks")
Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
 tools/testing/selftests/vDSO/vdso_test_abi.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/vDSO/vdso_test_abi.c b/tools/testing/selftests/vDSO/vdso_test_abi.c
index 18073f83ac27..3e4eea19cd50 100644
--- a/tools/testing/selftests/vDSO/vdso_test_abi.c
+++ b/tools/testing/selftests/vDSO/vdso_test_abi.c
@@ -119,10 +119,10 @@ static void vdso_test_clock_gettime64(clockid_t clk_id)
 			       (long long)ts.tv_sec, (long long)ts.tv_nsec);
 		ksft_test_result_pass("%s %s\n", name[5],
 				      vdso_clock_name[clk_id]);
-	} else {
-		ksft_test_result_fail("%s %s\n", name[5],
-				      vdso_clock_name[clk_id]);
+		return;
 	}
+
+	vdso_test_fail_skip(name[5], clk_id, vdso_clock_name[clk_id], ret);
 }
 
 static void vdso_test_clock_gettime(clockid_t clk_id)

-- 
2.56.1

