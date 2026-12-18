Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603191;
	b=qeOWcq2HcKmwtI7MIwXfyYQOVs4FHU44AJ+Wjf+wE+aEbjQRHKLlJQtley1k+oO6vnjt
	 Ly4qYd96pxL3FpC4nVIFx54xFcZJPAzefMoKmEtyRwFSwa6+HErIjbRAh6RClul0Fm00w
	 FmXGc/f040Xkveh/Ypcqw/+EM4v7Lpo7YN1hmXtVT7Z3/yCOxnxhBCKc/1BKXzDv8oMMp
	 DkoV/HbWk1LPDV8sHZ4z+mpw/6G1w9db/MZ9fpgw5J8/v0afF/FIkttDAleDsEHWJV/Ih
	 wSrjf8a+NltgGLBGSDtnJtl3sCPyRGlBCXmm8K6wzlq6IOF9BTVlAyIz8O4uYL5lTMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603191;
	h=DMARC-Filter:X-KPN-MessageId:Received:DKIM-Signature:X-KPN-MID:
	 X-KPN-VerifiedSender:X-CMASSUN:X-Originating-IP:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=f3oQ5MjaWnw4jsLgt0XXVbc8SoDkl6zfj4miGXY91vI=;
	b=ZbxKA6mnF67UVnVmUx85FMMWnSE+92Qk0m5Q55UnnyYQJ+uNyQvHA7rBrjiB+eqvVOxh
	 tinNbbR0++KsGpU9zKtWeripT5vnzJLDcGTXkGvhk1g+93V2KXlz98Usdgi91Ipq4ah8C
	 RjA57esgikVv8OC6H/8hZ+HMg6l9V7u6XojIodP/INEbi0klAiFzhqiGMtuaF3EIVCKvp
	 Sl3YfXtEJ+doDPBggDxxWVmW9++/3iMIJfbCRX9EF8CHMp/CT9gL5yIoxMcVNtM1scBEb
	 S39wDm8L32d4+VZdeeaZr5OpzcSrMR79uM+/U2at7wGlMOrvm2wV5aG4pCuMDjzVEoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xs4all.nl;
	spf=pass smtp.mailfrom=xs4all.nl;
	dkim=pass header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=jJOC3doy;
	arc=none smtp.remote-ip=195.121.94.167
Received: from ewsoutbound.kpnmail.nl (unknown [195.121.94.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FE0606A681
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 14:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73FE0606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=jJOC3doy
X-KPN-MessageId: 229cd066-faed-11f1-a69b-005056abbe64
Received: from smtp.kpnmail.nl (unknown [10.31.155.37])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id 229cd066-faed-11f1-a69b-005056abbe64;
	Fri, 18 Dec 2026 15:13:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xs4all.nl; s=xs4all01;
	h=to:message-id:content-type:mime-version:subject:date:from;
	bh=f3oQ5MjaWnw4jsLgt0XXVbc8SoDkl6zfj4miGXY91vI=;
	b=jJOC3doySkxMxDtm/w083SeemvOE1HdHhXycPcnZs7vzhpeA7MbORKXWOeeTgiP4626Sqx29RmFAC
	 slrqshxWpopz+sgLhvDnKRhKlgtmnmZISbnPDxgM2OEIMfh8x6r5XSMWuW3XZ/zdYL5CUTtALU4DBY
	 0ACl+B2VAbOiZnYCpQpDS7zeVBDCUbdAowhbVz3R3NwHnQzP7vRKlFCUnoiXgwA1Y52kiYs2uBviRP
	 jKCCk8xhb4eIFkVRy4qnrupCxPMrCzWmRNYtAb7ngdF3I3ZXclZhCI221lA6Xgy937vIyKcsgrC8lN
	 u1VEJ4U2AvGEBNkfqE5B15CMOQ+ZZ3A==
X-KPN-MID: 33|YV6R0H0rD7IoDKIXujhNzlKJ3ts5yyU+RlNCpFIn9X08aqVu8I8l+8ER4kqi+Pg
 TFd3jG//74DFjJG0A1X+EwbWQBUz8Bc2GWXwmnR765f0=
X-KPN-VerifiedSender: Yes
X-CMASSUN: 33|cz8HUZOd4RngGsNxwIuD7tKKkasyiAhsg+Z/GLLOpQjCi1Nk3/d+I2Uca14AiJn
 RFec52OUTC4ZKNzm4oyGyow==
Received: from [192.168.122.1] (unknown [178.226.154.85])
	by smtp.xs4all.nl (Halon) with ESMTPSA
	id 227c5e3e-faed-11f1-af15-005056ab1411;
	Fri, 18 Dec 2026 15:13:02 +0100 (CET)
From: "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>
Date: Fri, 18 Dec 2026 15:12:27 +0100
Subject: [PATCH v3 1/3] selftests: pass the timeout override to tests run
 in a netns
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
Message-Id: <20261218-kselftest-run-timer-v3-1-f3d43a5087c9@xs4all.nl>
References: <20261218-kselftest-run-timer-v3-0-f3d43a5087c9@xs4all.nl>
In-Reply-To: <20261218-kselftest-run-timer-v3-0-f3d43a5087c9@xs4all.nl>
To: Shuah Khan <shuah@kernel.org>, David Ahern <dsahern@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, 
 Hangbin Liu <hangbin.liu@linux.dev>, 
 =?utf-8?q?Ricardo_B=2E_Marli=C3=A8re?= <ricardo@marliere.net>
Cc: linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>, 
 Hangbin Liu <hangbin.liu@linux.dev>
X-Mailer: b4 0.17-dev

When run_kselftest.sh is invoked with -n, each test is run by in_netns()
in a new bash process, which sources runner.sh again and then calls
run_one(). Sourcing runner.sh resets its global settings, which is why
in_netns() explicitly passes on logfile. kselftest_override_timeout is
not passed on, so -o/--override-timeout is silently ignored for tests
that are run in a network namespace and they use the timeout from their
settings file or the default instead.

Pass kselftest_override_timeout to the netns shell as well.

Fixes: 9d0b4ad82d61 ("kselftest/runner.sh: add netns support")
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Reviewed-by: Ricardo B. Marlière (SUSE) <ricardo@marliere.net>
Signed-off-by: Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>
---
 tools/testing/selftests/kselftest/runner.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/testing/selftests/kselftest/runner.sh b/tools/testing/selftests/kselftest/runner.sh
index 45fb8ec38493..bbb2e61f323c 100644
--- a/tools/testing/selftests/kselftest/runner.sh
+++ b/tools/testing/selftests/kselftest/runner.sh
@@ -169,6 +169,7 @@ in_netns()
 		BASE_DIR=$BASE_DIR
 		source $BASE_DIR/kselftest/runner.sh
 		logfile=$logfile
+		kselftest_override_timeout=$kselftest_override_timeout
 		run_one $DIR $TEST
 	EOF
 }

-- 
2.56.1

