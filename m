Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272813;
	b=PfuE0la/uLQQMmnUgWeEjbD6PwP+mZZuVVm6hW+JD1a1lI3+7QJpyFCCNo3QX3gggfc1
	 +Lwacc90rFQaYw8RX7LetGCMU/O0GzhMWdutB8AYk+dL7af6dpVksFAU6gUEHIY6ylfd1
	 il/M+M/nCr52PFu3QDj9OHMLJESC461EtIGAqZ7CwKfcNtMnj2ThdrYiIVJSnD6KDA3eJ
	 QN0C0Nm+xlLa5yULJtRvjT9IrG4QP7VNcMms/JHelohak5HAD6EhZdGaJP0Ua/pz4x4rl
	 TpTWmxcMEvHz5/60/RDlMDTZj/HDfGwsnA+rqRQNrrL3AUPtbhT19AWhPu7YjX8+m5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=ckjW7hYRzHawxhp02ZUNhu/Yliv08FXYBKXjXgVEusA=;
	b=P94ebXIBgOwbkvfAN8mJvOpaY8B4JRYjXnT6KnjLrcO/tjrU6xChArfBv72890lzT8qt
	 nAaAaBqiwbfwI2aWF19DTBd4frlt+NI9vc2S14tQTDKpZqTz59QPKBuMv3Iscm3WM5KMp
	 sEKuCf57V0YCGKtO+WqhLOTvp8W72asxFrFgd/wtB4p32RFpGh9Jq/rFzdZY5+mmP7mnn
	 QIdpHlspgQozWmbUD9MB72nWrDXUnTNOV1xKbQuYujKhi/2Vsy+MOpZdGoPzpg/JpFTui
	 3+OPgwjQ0EX57u/Q186E1jsOrc7cOT5yH4eL/59CuwJWMcjZSgtvIiz1tqMCSgqgV+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MML0iXDN;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C67C606A31D
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 18:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C67C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MML0iXDN
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f19728fa01so28937575ad.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 10:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272812; x=1797877612; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ckjW7hYRzHawxhp02ZUNhu/Yliv08FXYBKXjXgVEusA=;
        b=MML0iXDN1PQjf3VPlB0tvRF7dlHuYBORdMyw5r4WPJgqvKcvAY+yucn0kqmRX9wSVq
         w1OyDZfZ7eYmixJ3FB2JBpVWmXmmJ4aq/pJ4//k92ZgYdjMTg+Xr2tnsNYL4cnVc0tg/
         UTvJaYsSKkbr70hLC0GwyIosFcss5xoreb+aVizpKsDnRsO/Pw7IAhcV+wQSfNh3CLS0
         TvSHCnvDv+pCJ2Y+W99fL0HLPTe2zpPEenEMLBKPIOz+pXpcz34pORa/g6rEw2pRuIXe
         fQ0v7FZCF7yciseZ83g132HhLKcV1a8HY7+5Re1deGNHJRRSzPI9K4L6YwnLuDLNRHjY
         0Z9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272812; x=1797877612;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ckjW7hYRzHawxhp02ZUNhu/Yliv08FXYBKXjXgVEusA=;
        b=Pfu6qF6ASb0+USa0mWRQmXVhVZjQ5YxgbnO2CKX7T7/1Ll3E/Kg9MIDfdzk5/jmwDJ
         GXwvHj68PV9t6k2aaiH0gdW8jucEbFltlPM7YXbe3bySLCI8YCr3RopvG4edKNhMFZ8b
         EGtrF61XZpBEsIOgLZXnUBngsTNV88vP/xV6ID/V7q4iN2WdFvoR0eWma+tAp7kNBrki
         4OY8ztF5LcIqmaANuTAESfH8yZrYaW4ULaKNGBZVuYm6fXCw24PHpYxuIHVZK+eFheqk
         gdZj7BX8MCWpNM0U4xohfrOFM9/drgWRHYr+TYgzWmz5hNSudBeMzJgkoo+afa4aDjbw
         4r5A==
X-Forwarded-Encrypted: i=1; AL+hErGURtHZmEH1aQzQrtqwvZG4C6J7BxH3KzoS6LOF9hmnIRp45AydeTUFwyplvNwxPQU3QRby9TyFQy4ZB32ofHw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yGrdG8AIUI5nRsaCV2awj0YB78DTSdc1idlVb6W9sjxCha0z5
	lktcHB9kHKNdgOazcEdQwMBWT8i12idGDmAP31LiiARZRHWyhW3p4nWL
X-Gm-Gg: AZFdTZdMEzhgZvHwf4tmrru606IYlivndu4OJBcY+b0ANLwjMS46C1xpiRY7Flugiun
	xlb9F2n7Z02SKzveBHg6isSjxIQP3ZNogivb73Ukol1kPjVNvHVwfbKGolQTxwG62rVvaTwmQEO
	V10p6kA9kS2hTLidhtx3SSniCyl0aRTRvytJ3HEjIQdUGAhUVdhRtNBpdsozaqSLRKAGD9gO755
	jUFE/I1gclilOkrWNPImzE10fbYIx7Gsb88Fk0odL1S8yRhJKjdEKvhVkuoXfgaethWALOAoAvK
	zBsPZzXjpQq7yKcvILn0e7lxIgAhnxV1PFtNbVfnPOg4QTim31VPYyhs7I1pUYXxj7eSpzctDxT
	12Zz7avfNgYd/yX5VkQQ2Qzb2FEXzhUMMMozckK9NlP4yEHj/VfaZDBGW7kf50tVxPuBrqafFTH
	vTYd0DeHjTpR4oDq1dw4ZF/7Ra5y1/uDdGHMMcNhkpQwobjddillKlpnMMc94nXlL8EoISuGAZJ
	0UksYQZKIDFnnC3S0v8vIJ9dFeMORHIPWNV22iWnrRfoBn689Lxcnnuc+Ek2Idt82s4JdAnYxX5
	rRWLELpxe+b+BL9x8Z/OCjvzGL3NLM2sfyL8lvJq397E+I7/QB2h0MKIP06q4Q9UwIgKLVoCE2C
	6ruBKL7P8VAy6760Ywj5A4Bp7vF5/W2a78WgvFuA714UG6QY3nhE3AlhOjxqiNh4=
X-Received: by 2002:a05:6a21:2c04:b0:41e:f90a:16d6 with SMTP id adf61e73a8af0-42341d1b25fmr6551248637.55.1797272811496;
        Mon, 14 Dec 2026 10:26:51 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.26.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:26:51 -0800 (PST)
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/2] selftests/damon: support 32-bit systems for
 access pattern age
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:08 +1100
Message-Id: <179727156873.93.13303082590960872007.b4-reply@b4>
To: Enze Li <lienze@kylinos.cn>
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, shuah@kernel.org, sj@kernel.org, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261214081531.501398-3-lienze@kylinos.cn>
References: <20261214081531.501398-1-lienze@kylinos.cn>
 <20261214081531.501398-3-lienze@kylinos.cn>
X-Mailer: b4 0.16.0

Hi Enze,

On Mon, 14 Dec 2026 16:15:31 +0800 Enze Li wrote:

> Use _damon_sysfs.ulong_max for the age maximum, as done for the size
> maximum.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
