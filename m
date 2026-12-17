Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533911;
	b=dsXBwd78aIsfn/TSYkPg+neXkPn6MnKLmsdF0rYhlLqAU0AG9wd5GNf+X6mgyFz9MA5p
	 QfO3WyRd5wimFw7wGj5gQXAPdKhxqetSL0TyKMgcQtYQiGCOaSuHuL76RPjQJj7RmGufx
	 w8cYNS8fxByIfpRpH3D3DAQwcKt+TmVYiBsjjZC098LcoS5ZT8XOc9GsDpLjylt2rkmiE
	 g1osNCym3xcVng8uBDsDIjxKdS7ERTShhaEbJup2YrvpI2Wjjs/RfMQS8CbugDjuD3EsC
	 9P+1fVCz+zLlJ1hh6Hu+bWFSKOoHZdm9E66JUX+JrEBYYe+9qMSwcx5zEv3DQUqB0Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=68fhfNhMiA0ZkXroPQUEkKtCK/NXNs2Ime/OIp5dYF0=;
	b=cW8NQHeULMf7Ea6njh3lzEws0kwi6BAGyAt4p4bme/5qQSO8f718v5r9MzMVR6Byv/7M
	 a6Cogw/y1YiPJgmMcPgEvjh85b3jAdcYxEG7RDiMo0x/+NEwZYPYIbAPnMPRzM8tffr4C
	 eP4z0G+I6FIzOhrEoQSdMEpQBRqv54sKYLfA0VPBN9opUUAlkE8/ajYAkROl8oICxDrFC
	 NwJKCLY14v1Fx0G5Ex3pOzDjVYTkLmc8xZ3QtQYY1FGmYB0iojcoDP9e/g6/kAqlhbctc
	 7mcObCaCNspwKLnh0JlzhTZxptbOK/vtx4DOVddM9KlyQBdtwTB0SFDuamnEkGOcJPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGcezWBk;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B21DB606A323
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 18:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B21DB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGcezWBk
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso10741865e9.3
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 10:58:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533909; x=1798138709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=68fhfNhMiA0ZkXroPQUEkKtCK/NXNs2Ime/OIp5dYF0=;
        b=JGcezWBka0Jg24s+RwVPspvUmLSOfZ6T0otB69NHM+mFj/+I5Ca5Pywj3owIldx+KD
         gIoRf599dl5L64KMTg+HvF68Dt1b62Ie9MuDIYHNMJdN+jtVG0B1+p8yMfzVknxgJO4X
         1KU8jg9JbnvnlWHnVTC+GUl5/HjRfABZqEFH4J5DUqJxAf8YpNJwOrcW91AiOx6yVSrP
         tA+GY6C3kKex1m1tjv2y0E0vJtzWAHcXjpKabZ4tWTuibJQdH1cb7IDhy8GwqVzSb8WZ
         zClPe/VKbEKlExsAJUukW81GHAwkjQNypuMvNGeHokEy3g0bSAGJk1b9L2d22u6eV9CK
         jMFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533909; x=1798138709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=68fhfNhMiA0ZkXroPQUEkKtCK/NXNs2Ime/OIp5dYF0=;
        b=SVgEX9t9j9YdFJvTxfMbMDO/l/moKEelxzLTNaLwDXjQ0TElZYMUvo2PAkiNVv4cgJ
         sharEEaxw+T6PdfbyXWeYePL8gQ29kw8GMT0O/wsFCUIy71EzE3OiUksM0WSeTxgqSDP
         p1vmX21y3+8Y7M/AWRdUVqGs1DLI0ubB+WInm8pDDl2Y8srm7paoQVV7R1Qg+7yKEKs8
         N/0VVZKXIrgsNXUZrH/tPvBQ+FYZHVpRa5vvr9sdf5qHMiGifoPNsDqHET7vc3DCQzK1
         nR0USLt0KBfL4YvaHj8YfOBW75nB1XisXwffybmFyg92CN73Wn+NIqb2X7twa0pPRN89
         GstA==
X-Forwarded-Encrypted: i=1; AL+hErGvs8/m573XeIcHJrbBLj/+bZ5XhbV5yUXYumGaoCp6G/mUat2OJywQw0L4c/LOEmCzDrGn9IVu/lc4xJTqLCM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkvHuiAIWfDwST54iFNV24KZvUVVzQUOYyie7F/8oS4UkZn5a8
	sh/dRnlu6pe+GhtdU7gb73lMzEc7L71vOJN9tRjvmjQrnBs+uOkQLSm7
X-Gm-Gg: AZFdTZdb3YL9I2m7w1TTkO2CcKigM1ywHs9KC6fafUG5Y9cpQRCdVajI5IZsm5gFBvn
	OOzs0cbfA0hBpo+MhVg3UQkoU84hRvLj7nGROx2PhL45jKk0qGkB8S7ctxf/N5DetCo6I81Dw+c
	Yx3frQMj6lXpxF1pLp5vZafBFM+T36FHzIvYq5J/LcEUZtInyKOOlBmR36xXLQPWSQDgmXkwJGc
	HDqILnSFJnhcTTt+zN8L3twvaZMqgndnOlVcLEpCoiViPplAeUHPVhFZEzvqzjTE2e3GnMJzXKD
	HRr7jLAV+tLxciw4VCAtew8bgUmTG4mcppQvSvQryBukWDAR+S4jS3+Uq9waCKTqGLtx6c3B063
	2v57o7kSBEnAaSYl9v8sqzUsa18AJFz9wvICECF/FOPnbcMzdYOc4quLSuaXMWFd8+wL8VqxeQM
	IpqM0q8eut4/WdS5aj/fVF6t44nUoOW4lueZ90H5ZhrycszxhB3wEP+iTxfDyTCxvGhXvNqaycO
	opjLIltmLCogIHX1km79ExVO0UKaBhkojkTwxeTDaFJEC2AITPZ2XJzNBz6PXCCW1rcxJCpYb9r
	iFv326fJPYZs156xJSLG2S3e4+Ui3bJyl+nM1SKsSye41lZ8A5WxwgPbLr/xGBlsL85wTn0/rcq
	Vwq2DVO2WJP98tzap2s8hECD+gsI=
X-Received: by 2002:a05:600c:37c4:b0:4bd:97b3:51e6 with SMTP id 5b1f17b1804b1-4bd9e0ea1e5mr49011915e9.35.1797533908705;
        Thu, 17 Dec 2026 10:58:28 -0800 (PST)
Received: from thinkpad (79-139-186-80.dynamic.spd-mgts.ru. [79.139.186.80])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm199098305e9.5.2026.12.17.10.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:28 -0800 (PST)
From: Andrey Zakharov <dedemorow@gmail.com>
To: linux@weissschuh.net
Cc: luto@kernel.org,
	tglx@kernel.org,
	vincenzo.frascino@arm.com,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	broonie@kernel.org
Subject: Re: [PATCH 3/5] selftests: vDSO: vdso_test_abi: Drop the getres syscall comparisons
Date: Thu, 17 Dec 2026 21:58:08 +0300
Message-ID: <20261217185808.1276740-1-dedemorow@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205-vdso-selftests-alarmtimer-v1-3-da2313f7e6b3@weissschuh.net>
References: <20261205-vdso-selftests-alarmtimer-v1-3-da2313f7e6b3@weissschuh.net>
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

Hi Thomas,

A small question on this patch, in case I'm missing something.

> --- a/tools/testing/selftests/vDSO/vdso_test_abi.c
> +++ b/tools/testing/selftests/vDSO/vdso_test_abi.c
> @@ -16,7 +16,6 @@
>  #include <sys/time.h>
>  #define _GNU_SOURCE
>  #include <unistd.h>
> -#include <sys/syscall.h>
>  
>  #include "kselftest.h"
>  #include "vdso_config.h"

With this include removed, __NR_clock_getres_time64 no longer seems to
be defined for vdso_test_abi.c on a 32-bit (-m32) build on x86-64: "gcc
-m32 -E -dM" shows the macro on the tree I used (next-20261204) and does
not show it with the series applied (I checked at patch 5/5). If I read
the code right, "#ifdef __NR_clock_getres_time64" then takes the #else
branch, so vdso_test_clock_getres_time64() reports every clock as SKIP
on such builds.

Is that intended, since vdso_test_correctness covers clock_getres_time64
after patch 5/5? Or would it make sense to keep the include (or take the
macro from another header) so that vdso_test_abi keeps running that test?

What I did not check: I only ran the preprocessor and "gcc -m32
-fsyntax-only -Wall" (no warnings before or after). I did not run a
32-bit binary and did not look at other 32-bit architectures such as arm.

Thanks,
Andrey
