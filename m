Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527496;
	b=E828lkTauo17i16AsWSebM+TqPTU3Wxo9/7OGnZzKsrApLfV9QkXDCmaOQJrHm7ra8bc
	 nFaLk98FEt0JxrWpksB5cSO3nGF3y5MCNLWQUtXJlzXS2CpvavjROXEnXYLHMotVkOFAx
	 ATLgFXd03ujhY0FmDX1Po+bRPXLxUhWwHhV1VrIpFb8+QkxaFHPU7Ln/24HClGQRZDoD3
	 ey8ESmw4W9mxBoXYITRkv/r2RiKd+JV8mAPR7YAgb2vYty6I7hym+b9w8XoLS0tN45rkV
	 fj95VxZ4wAmqfcNSnTnSu20jGQ1ArMZBu9NsDsmyRTjTWpIK5C6HHjFgprqXdKkBhxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Mc8UPkjLsBUiYHBA/PZygEnmq8GIX2lodqIrHxaE8os=;
	b=bNAPlTZEq7i47PCWc3BMtKBtWmHPhllGBluvoCJE4oKPL135bEh1DZiUdzmCwcoAotQL
	 IPLMdLQQrRGOtAQrRBoHSRoWB1nypU2vxpvfU3I4zarO+mhSFYOIU6vwRWR5rgiUR6Kzt
	 erF1DFlM8Lf5xNnThQ6gOEX872exNfyFsFBWa2W2qXzzOl//puqkjHiGda4RdNJLVUPPs
	 U2ytinHWPq7TdfzyLGvwxaaU9aBQ9WzuZF4AaakXdSYHtzMQZ04SsLnlBQOVHmIEJlsH5
	 ykhNxrkwTeQnRRRMg1Gct7iMfWJBwgk6282AwCEUP4/AJody8CWxkHSmNoDrgVyE4ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzO9XxMU;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D24360A2612
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D24360A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzO9XxMU
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso719401f8f.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 09:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527494; x=1798132294; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mc8UPkjLsBUiYHBA/PZygEnmq8GIX2lodqIrHxaE8os=;
        b=AzO9XxMULVmxCELJjudpZVJbqrXfUvyn+ryHbsM06ns0DqphAwg2ueFY+k6XDkGMA6
         Ksc/d4j0MXC1+LiCDVreLm4WfyUlAhO07H29rYzc+amhcVsGH9xDT7IY1nR6XBbuDCsE
         pSi818csxxaUUt36wNZJkiXDDRj9m1tMzkSrfjebTQ4v0Nvf2EWWaJzAheJSuY6RdLQT
         2DqIaidKOKOY0bvuAi1sh9QInvcBGBCYZwX4uy6p2XYvdI54E2YoFHD+EHRaFggHABCF
         kn0vS/5cO0arsdN9Gtmizr0MZvUYwnpDfgN7BWMWTbwiq+nS1XWtqGdaqcelB/Ibxnnt
         ZhgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527494; x=1798132294;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mc8UPkjLsBUiYHBA/PZygEnmq8GIX2lodqIrHxaE8os=;
        b=JfqxZRlonzJSFZ37+w5uDei5yMJ8NdIF7O2k9YWkjak2aLRsf6DkCDh583ghFc6K1p
         lL6RAtCl0Bs3H3tCLhoLCOvmYYIlqgfLQ50lnqB72aj8hpPLqROO7fC4haURMj5kWEra
         oAfsK9dei90AOQIfI1mqoLS8VoUtHlsqWnGsbyZUQBKwrVmSl99LI1saywMwhO8wWfCT
         k2D397gQfdx+8vQAA8PQoLXJSsKVI6MKh/Ph/r4bCrTNVfNolGRI3WLsSUeS9PsnYYiO
         mEGTfqLCFVQJAUnKwisa2VSJik/iLnEQFA3X0EMQySPMkwecGbvrg92VR2MYXdbVY4rB
         tIaw==
X-Forwarded-Encrypted: i=1; AL+hErEFPgIt3F6tOTOKpinyoivQFaEEY7AxrGiP4Z8vAWPOsFv8BIjIAjUa4DZK3ipF/TgAJqhxEzUqjHGBYzVcblM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFYwhIibWVfU7R0SW6YXRul6Bk/NbUnroDS61khdgQWn/ruDc3
	5MFnu3hO4GotG4dGEv9x/gR+CzXdaj+thjxxc0XBYPDzampTw0OGuvds
X-Gm-Gg: AZFdTZcG8W1SCX0LaYUNVOi+SSBCrcSCZjJdvmBDy+R3z25M8CGuh84ii018Jbgz1tI
	SwZR5h3JqKCNSDz2M8ZtC4WsQzqlgVjLbV4WWiZaIS/0swkYfQSpfA+4VvMC+C1QP0P5382S8lO
	mz7e0bw5usEADhSBP71kkN9O8aB8mIRFQrelSLQNYCtKvCsCnBzqxolbuk8J/7in69hXbvJ/TaJ
	jwsw68bl465kJ6x9QBkX5hm/o8BYVS6NZxunBCe6EfJ7VNGttm5cDPUcfQPEgFg9mgKg5Bx+1vx
	9sbCQHWOHue0TyGj/vOA3fuFKljbA2xsP1gGi0nY4bQxRolD6koXC6PJf/HsAtCQhjHnwf/ak5B
	60kK1B+dkEpldvAHCoDKVTvauCSarQO8DsMNe6tWJ+wcRdd58B8qylR5Eh2fqShas86hApB5qPP
	mTuCokyJGuR+2of7d9I1K3ANeXSIUKM+aPpF/mF8qCM51NUdJLWsn5VEKit0sxd/OukmT5N0SEr
	IijiYgW7aK9VGjMrTBfiofF7VdyFNlbnYX6GkSGLU8pJ5u2ObrkFE+INjnBGm547Jx3/Gm8OQk4
	kUZxyvVR8dss+XVeLdqmoBGZn3VbYzxbA38smSPpil0+V8UxaGDn0oaBdXVsjieZKQ8DAQu3Cjo
	=
X-Received: by 2002:a05:6000:2383:b0:4a7:b365:19df with SMTP id ffacd0b85a97d-4ec1d5ab538mr4401974f8f.35.1797527493838;
        Thu, 17 Dec 2026 09:11:33 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14083598f8f.33.2026.12.17.09.11.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:33 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:10:56 +0100
Subject: [PATCH v3 06/27] selftests/landlock: Fix the reported clock tick
 rate in fs_bench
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
Message-Id: <20261217-selftests-refactor-v3-6-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

Since time is measured using times(2), ticks per second are obtained
using sysconf(_SC_CLK_TCK) instead of CLOCKS_PER_SEC.  (c.f. times(2)
man page)

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/fs_bench.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/tools/testing/selftests/landlock/fs_bench.c b/tools/testing/selftests/landlock/fs_bench.c
index 78d1efcb2d20..05082562d272 100644
--- a/tools/testing/selftests/landlock/fs_bench.c
+++ b/tools/testing/selftests/landlock/fs_bench.c
@@ -32,7 +32,6 @@
 #include <sys/prctl.h>
 #include <sys/stat.h>
 #include <sys/times.h>
-#include <time.h>
 #include <unistd.h>
 
 #include "wrappers.h"
@@ -206,7 +205,7 @@ int main(int argc, char *argv[])
 	       end_time.tms_stime - start_time.tms_stime);
 	printf("User  : %ld clocks\n",
 	       end_time.tms_utime - start_time.tms_utime);
-	printf("Clocks per second: %ld\n", CLOCKS_PER_SEC);
+	printf("Clocks per second: %ld\n", sysconf(_SC_CLK_TCK));
 
 	close(curr);
 

-- 
2.56.1

