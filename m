Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272688;
	b=PmgFZa9zip8byic0wvCZkpofpUtiqZPrgr713QqaXXDVS+ETh0X/Grs7kP4VWRyCh9dF
	 348SeGjs2koNPMVlAe3BU0oBHbAtOAnMaEWlts2HQ3HA5PcBYdqfvFmhPp8v1UKGTYY8B
	 gRnvJ8ITexrE8hXqDzDpYyaYtRuW70iWE7VBl11iuUdI156T302ZliqBArAPMZIgfdBpu
	 UFqo2qnYuqO8FiPrNNxqe1kmrDC4JshWK/iJ0WDENufwlgn8q7LDZ9CozXH+3pyZpu7xp
	 BS1Z1K5fGoRWjxcXVO066v2Jddg/gn1wnPRqXy61utAr5g535ooJIwJGwsON0aAMOeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=Hi8ItEm5rSll854PpF7YNcQoQzyEbbIH5hkKycCDDo4=;
	b=FvdhSVcf4bbEmZFhzn5+aMfPmeamJficy3xM58L7FHtxR5K/5VHwpBFok5jvrorJ9qxX
	 vEq2rtpJFRzajWLAijiJS92SuRFbcnc88fCuKkeNfBpuxbud0zxFNhH4ABPqWbN+EhQ01
	 SFlZPo9n9ne8jpniJ4E3zAcQJxzISWXuHp/rkMgFzb74Pgq0C1UZxExs4slTw84LGr66P
	 oB7BKyiXowXT+xdl84XQLiZ428lPg3iUHocf+UlCwk0QmXKuJ9DRB5aUTKoe2moz/T55T
	 UsSvPSraYJiuHrmQDtCNrq13wC89CqkmQwtI3iqULStC4fNuxMBuQ1J7QGmsBmFODcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UoaSUDN+;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01EA3606A324
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 18:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01EA3606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UoaSUDN+
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2effa00323fso16019725ad.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 10:24:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272687; x=1797877487; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Hi8ItEm5rSll854PpF7YNcQoQzyEbbIH5hkKycCDDo4=;
        b=UoaSUDN+mXDNO6qRp+Liq9OAvjkiWDA0FGi/2Y3qw09QPcZYPpBHNq+apL2tfNmBH7
         lWHl+kzG/IoWY3bSpqpj+gkSTWIj5aBPrM7qfIXA06JIirb/4pxb8BKqKcf6+mEz+zy0
         Ra2nxycQbn+x/4RE4iR79RPfVQXHk57F8c0eUrsvgIs6uYkKoyNLzgoFl1YSmKcXE2p7
         QELR9kHCsAJpzfWcfqZyN7psiw7nN6FXasctIPZV3Gi6fSj8uHqP2J0+1KYKjECV8nhF
         tLWKLVm4I3Y1V76tsWDbM0uifohoiqNoTfAeZz1iddRl6RCAs3Bm5OtdKtyHVr/NCWDR
         lYaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272687; x=1797877487;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hi8ItEm5rSll854PpF7YNcQoQzyEbbIH5hkKycCDDo4=;
        b=z2boSUMXrjgKjnCtext0q92e4xVSZwY2IbE7sFv95lH+hA5f6KIfpV1HOGVCxAtm4A
         8fn1j4esDP6Xg3tUG03W2WQXPC8BthyivGg985BYrie8ZsM3TxAvVwsFmLSw8pGFtuVz
         bQ+1VEH0yj3IerEwaDxNPtgEFVpDMd8K0gEFRn0guYIS4lI4YEOVdtXnhybIQ3q3Um+q
         0Pd/qLB3QGk/qz6ojgij558ML+rGVKJRdVmqHJDkQuJaQeO0fiyR+UTdm3QkGQHwRbjl
         SzVNEAYc2dSC2VbegRXrevkV6ykgoHyoWiK9IRHTB/gRBGKsGotSix8Ze+KwdrShdYj6
         yeHw==
X-Forwarded-Encrypted: i=1; AL+hErFCACQ59bf8PQIGSQrcv2nnaBhzu5N/JMGYSUa8N/zepJBH0XeQGqy2F8tvl+KZPsmNQwP+S78Th+tbmws6jck=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lbtzMhVQrMIstworXaookN1YpV8mFX0qFr41SoNd04YrKIaOC
	L5l24dCrkCiuftg/rtyFSVOSuLLFW0yhkXRqFMIH1tT9Vk0FWNBlAP8A
X-Gm-Gg: AZFdTZeveRBSpOVFppVgdzPwXnCobKcyIAPwqISrgLCsFw8NLyXQevLKxQvIfxm8hEH
	UOZRLlUdsb97R5tb0VycZIsCUdAeCT1GbdxCVQPkU7LL9V5ndH3/EFfw3wDt+b/RrpkH9EzaK6V
	XFcnVM4Rzi/F10fYS63wQYwFvnUW6Bc2RIubXOKIPfSL+Hs/hDdUpuwcPZ5upq6ML9Xn95QC744
	sEndUsJRdiuC92qTL0RI0DTwpchRT3+d08EkPQuPF99a/IOARdzdX2o5T6o3Kr7PfNxAJTg8Ssm
	MFRpCSEKS9UUWRMvmHVvvRsYW5yxzgb91cHIiLdZ2VXGJ5xD6CTrM5iT+n0o5X9H3qSaPTB5OjC
	TmuDlzrymyZzv+IC3b7hMasfB4MUyFRdk6VSfxemIttcMCpwBdeqoD/o77sCOyvO+gFGU348siv
	eIq/Wyrdlzacuol4e8ZKs8h7p3B2HhGrgN01hf7/bKgLqWpYtQknKvumZZ7DxptvqQvmTc0KMFJ
	ajMoGnSH8kEkoqxN+KonzyDHXNZp6u0FnqqMRC+Rn+K9jiUTgRV0ZGd3OhCqMLl+YgSJAtQSvdW
	BJVNOlrXHyhAOZ0lViDxUZmQw6Anb1bPTzlqumiu422PbnKTP33A7bTd/L+Jt95Qbf4MU+2x2ax
	RKkXjVF0fLryfqv4UTDf7yFTZjxXoj443TYWUXr5nzHVEmYnXDMADQpBJ0QsIIA==
X-Received: by 2002:a05:6a20:748d:b0:40a:50b4:2a4e with SMTP id adf61e73a8af0-422f467581amr6246450637.34.1797272687147;
        Mon, 14 Dec 2026 10:24:47 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.24.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:24:46 -0800 (PST)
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
Subject: Re: [PATCH v3 2/2] selftests/damon/damos_apply_interval: handle
 early access_memory exit
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:06 +1100
Message-Id: <179727156615.57.16967254910521103137.b4-reply@b4>
To: Enze Li <lienze@kylinos.cn>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, shuah@kernel.org, sj@kernel.org, 
 Shuah Khan <skhan@linuxfoundation.org>, stable@vger.kernel.org
In-Reply-To: <20261210021206.112209-3-lienze@kylinos.cn>
References: <20261210021206.112209-1-lienze@kylinos.cn>
 <20261210021206.112209-3-lienze@kylinos.cn>
X-Mailer: b4 0.16.0

Hi Enze,

On Thu, 10 Dec 2026 10:12:06 +0800 Enze Li wrote:

> Skip instead of fail when any scheme has no stats collected.  An early
> exit of the target does not mean DAMON is broken.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
