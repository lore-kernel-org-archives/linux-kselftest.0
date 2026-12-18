Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587387;
	b=bwCer4X4d5PI8nfJt9dQihR+H+yyIbOqdLD8f1JJVzgSXeLcFVb9tk7ib8925RaIrSHd
	 j2bNurZHAOoU2AFeLY1j13gX8xNxUdu6Ahn2WL4Zzn8a9ko0lfs4HiMOEnY+FZTEJePnn
	 d7PbtWLxXu5It3DlD1UjDujrfPfOp8OtWsBozo9ovZ1kY8m2/29DVjESbo+7OnCjDBpZH
	 VbVX03id9r98/+Jt5SDpSBulvfIbvuO2fA7XceIrou8YE0fGE28kYjYkIvdX+BPu4mclv
	 Xz6pEBA/QdDbY6H/Yi/Hlw3IDVJRFkkQo89fL2Spge683IFp5nZMZAmzogsbFS0MMKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=nIV1C/fsKtziXbBOrmfp2CA6I72RsLa+YLvx2XGTKVg=;
	b=l//0mTUUqKKkoolf1NEo7llmBW3coDA8t5jry+fgbKFGN1ba3Gri2XhA+vQd0jre3EBM
	 8Z0ZNwkyv5mvZnT2dF3FXGlinqSDasbTQpFR7jGHucDZ1ZbhOmPrJLlZ0fV38PUeVwv1i
	 E8IA1V5FQXGG0KVabnHpnNlfKUq7FEDHK1cIjUx8if6M7o7NkkMLZeESYd8jd2Tj9FllR
	 7Ao18JIl/v1vQvTJCRSTY3kY+KZPto7LmV3MT0f9gJSUhWNYv/my7i1J1ox+lm2bpEwFG
	 H+nEt78gSlpXVSLJeRpMDxuMy/lec95N7MbHNac7dDRbxMCTcQEBV+Up8B/TAXPYoYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=DFltBYGg;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15452606A32D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 09:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15452606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=DFltBYGg
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ec5c465e29so83338f8f.0
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 01:49:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1797587385; x=1798192185; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nIV1C/fsKtziXbBOrmfp2CA6I72RsLa+YLvx2XGTKVg=;
        b=DFltBYGglTcFJpOI9f1yaNUdVzjAHGsR7w2Z39LdxPZ1DZKeeD9MOvNzksrBNkG4NQ
         9tCda9f8W5oCodyOrb/iQ34Qx4l6SeqEfAzfh1qxa7xBWKHUVoai3MNn0Nkevc3vxd8Y
         7hJJpVI3BY0useSsOznFVWy300WXADWIrwB4uRBxFf4Z1oYU5o3sHI+D/g1WKkewDGXu
         6PO1oB8dFnGfFH6jZiwwdoUf8nKCdtv5/E/l4tTgL+/LIgslVky3NWbADDeo88eZhf30
         z8MXz70J47y8a5I524pOGNM7dnO/co+HwGuqh5zCiB2c0PPvSa2qkpSVqvYU23MB7cue
         yAJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587385; x=1798192185;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nIV1C/fsKtziXbBOrmfp2CA6I72RsLa+YLvx2XGTKVg=;
        b=m9Zz/yJbo8A5vv+OV45/CvIVGFllEMkeZ3bYSlcjf/vaMUH8OqlUjDJM3Fz58ngIpz
         QZTyh4OkfQstaGBb+oIarCJPjq6Kbb0e+LhfAHOPJ4QDvwF9XLHTFq5if6GPOuVzf2SX
         eirBgpn8zJDSxM7ycGeakknry9YdSAZe14YwQpK61S7KQA6L5pRHCPPaS2t8keFWmSXk
         4NL1WOX8TWD4i+Bwr2RP8EzIK8olHSYj8Wi9ma0Kv5SfLMeK0qaLZ7ddIMURCKwy30PE
         43ADRhhuObfl20RyC+S8GwqZ22QnuSly+ukiZsonL700FaXEAml05CbE4iXQ/D/C8kPj
         KmYQ==
X-Forwarded-Encrypted: i=1; AL+hErF3Fn3mz7o6kUpFDro+zX6iqZZ4YyPflJgpgY56wDMEi8oiZ+hNfiaTr4so3mRHlalTfuQpA+HDOT4kPq6degg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvwIETnGbRlJZil4Qy7V+oG5fmgWDn+8KqwEHZoG0Am4QiMUn6
	c+B0EVIjPEUkOJ6yKNZ5PhaAYj4ibPbJx/bVRIev45GOOZzBimdMA5MCydG+Thc5Ru0OL5h7fH2
	uwNXLJME=
X-Gm-Gg: AZFdTZfp8316Wf8xdDvUD49ZzWkKHJ4+foYliCqlunHiwOitDjegZobOeKDu/eSjfkV
	DJw2lyVA7iM3TL6LKuUH9HlWudI1WwFSkvQvIeOGY2yFMFOXJ4k8O8ezgfpa1KuJom/FjQZZrJt
	6KCBE6rnSIzEN6voESkTjPw6zRUsl5fCcxxnwLCo0vVDy4ybffI9xRtNIstWkzprYvtavmrVY3k
	Q2qw7yN62SPHKy+OAjz05f0W5Mgzw7ib7adzi/jBpOywsqJ8GTUYg2DiJ0pbhwqe/Coq1c/nRWG
	vT+VWXLGIjXMs88YsWs02wl2sCmxG+1HzBAPC4fvOwNa/HPIBmHJo+sletroVNDWjVxgqG5Cew5
	09WTDSy6AqSq+evf02XM3xHUNIEdWSj+3mXK/dHmpAWinrSiJzkojY4yOPB8t1X8g75zHNriWq3
	mCB+xnq6ZpDY+p70S0xJuC4tamzjIE9gpaLIGQeR+nGoSp8NdRBY2YQ460csYp9Yt9faLRWGIlQ
	bzFdxqRFunoBzm6BmNXUZo0qRcgtbp4OU9rWmUH11t+lHd6yer25twBAacPwzUoPbf3VYFDLWmI
	iqSifdgoaY0i3dR8sDMAoFPppa/ndN7o5t/JGE8zRqP7oCSrqiJW4lzptRqZDuvp3MbPryG51GY
	hky4UBIazOhpV2BARioqX3szA5Byl73PNS5NzzHv7iBarRyF0
X-Received: by 2002:a05:6000:24c1:b0:4e9:c2c3:9a67 with SMTP id ffacd0b85a97d-4ec1e13e517mr8511931f8f.4.1797587385472;
        Fri, 18 Dec 2026 01:49:45 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89f134sm19799717f8f.19.2026.12.18.01.49.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:49:45 -0800 (PST)
Message-ID: <10beb8e8-a00f-41ec-93b6-9d57006bda8d@6wind.com>
Date: Fri, 18 Dec 2026 10:49:44 +0100
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Reply-To: nicolas.dichtel@6wind.com
Subject: Re: [PATCH ipsec-next v5] selftests: net: add a test for xfrm policy
 removal
To: Ralf Lici <ralf@mandelbit.com>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
 Sabrina Dubroca <sd@queasysnail.net>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Antonio Quartulli <antonio@mandelbit.com>
References: <20261217100133.209580-1-ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <20261217100133.209580-1-ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 17/12/2026 à 11:01, Ralf Lici a écrit :> Check that a socket that cached its
route while an allow policy matched
> its flow stops sending in plaintext once that policy is deleted, deleted
> by index, expires or is flushed.
> 
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>

Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
