Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288869;
	b=b6gtTNeAOIKDNGioz6PA9Tr7diypxfhMMjV2YbLtiriq0h7LobyUraB1Cfjs2gec9hJO
	 GB16Gl8JbOgqWP45Rv+1VnlYbpUEHcEFy4cLygAWAw5C1aSGi/v33+9mSpmrDBmiDkGjb
	 41FXQjHsL7TaY69OOqGP5P7dkbh9jB2LZq3PVeenJyMl2MS1fY/zpE3oW8IXw8u24gzU0
	 GXfQ/Z8RPhRkLt6I7ALl7rR9Odq2G9DQtISm66u3y506IknOZl69JQc7YrydHYNr7kLcu
	 lzDJ9QL5pLrY1iUtddJ7veOGYfky6y1bJjIIts+spatXVCr4rlGN/o5nTWQmlCz4xnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=yc9osb/dl/zO7RtuBIgOrQ7lEr3giS8SSM36Q1o4oK0=;
	b=aJY+RSYeJkUphrnLxJWdzHVZuCyvBfgnI69BcdAPfBvDSsxjDcJYsLdrKRpnvcj8uBJC
	 T4eEqFUTLhTyv+42MKQ98C9WRDAAPLutuQkqcm/ykLfdE/SzrEvdESg/sojAxG4R6crTp
	 20ae3kx8qYbUTAoPgXEgpSELMpe7TTytOWzY+Otd3A81WvumKIrYg2iPhslMIFdAcNQ9e
	 SvH6WQdMqUXprkctWwz2MTcdFTfJhNxuAbE6xkudp27lAVCpkf8pKTXInKzM4rgXA+fCC
	 8G08FG0icE2S604z7yrhBTcojEapNKujDWaBk48yJLdpbhQP5PwCp7+7mqf16jn+7Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=OLrXu7ws;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF27A606A32C
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 09:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF27A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=OLrXu7ws
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso32127755e9.1
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 01:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796288867; x=1796893667; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yc9osb/dl/zO7RtuBIgOrQ7lEr3giS8SSM36Q1o4oK0=;
        b=OLrXu7ws3pqKagYMY8v0PvM8m1xfc/emoIYobXonsLkw1gDmjwzCYSQEa10tT7boWq
         EYlUGELcnK9ryvR1oXCzPJje+E7+NLJvx+9GA/ceO2gIzhMp2yOU9zPnm3ddGYw+Dfc3
         19o2t4dE0FWF9ub4v7hg20wj0P/hEnJxgQvd2qECWLvzCdvo+rPV+0y7eGE0PswB66Ul
         3Fblw+mno+MR8X+b8B1rfIPkfrLSM56HuaFV78/Pnhblx9QxjA217+Gwlu+k1cJnNn3E
         Qu+f84tsqFLMSCngMp9Bz+le2A4Sogv7d5yC6hJ3645ChkQRFuP214dTxxICQg+JyfeW
         ZqMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288867; x=1796893667;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yc9osb/dl/zO7RtuBIgOrQ7lEr3giS8SSM36Q1o4oK0=;
        b=U51t07IDUXmjz3BfUaEJjRXe3K4Y8Mdyt3zIOowSjxSyQBo5JeEbc5r96FdNdF1eDj
         BfMPvbj1kCC2io58vsyiAPKW4vxQBeZf0y4ovmx/rNb/ajHnGTgCwAAzgmtmax6rLTmO
         dVkU6PbTvsFYLa3F2QMnC0gs30EbPXJCVHQBIlSKU/2REgyM8KSLt4PBEbSViv4nHf1V
         H4y4vsfVKdJWSMGRlvDPPelOqMghipC/4b9Oq174KwoO6r7pKuMEzdunOlu9yPjGwxgl
         oTzCfxcZvTCTFqY18o6PqAolcIJX6LOaFIpQPggj+XeHiAhU41X9GhgbZbpTeSDutSkj
         +BfQ==
X-Forwarded-Encrypted: i=1; AL+hErFLM0q49lWifed+3OSypBBD1vzoBjdcaa2/1M48tpAV1xATOnmnqdku6YXl01/62S4QaYFH5XUY1Oxf3BXGFQE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xV7c9ZuEtdev6+/4cXNMQkZba8Cs/+FXASYdXnshbGOImiHQH
	xiA0qvl5/0pf9bSPxulhs83+FWCXqpC78VU5uwVEwBZ8a1wxff/S0mzlqGKa1n1x8kw=
X-Gm-Gg: AZFdTZdqjvSx5U95VDprsiRQ6pLXcx0ezHArwX85yhxwyed22iN6tbfUrwDebIQ8h73
	M0/7oSdkWnHPnBdll/bvNKZrV7W9K6V9SS1zYTL/GTYA2Ujkre7ZhV8HZeJPE3xzr8LzUD8p3Ho
	gy15J1FHAqSzqzKraT7dOFzlogOZKjawMakW6WL4y1mfPv5yShvVXgt+T2w8mEx1vFkrXD2vY+r
	HlciZyPENIC12PdCDiG3CcC0iPtFK9LL+bjYzkwjsoYW8+lOxo935KsuJB3x6B/99pRyOICI4up
	PmUP/XnsA7sJBlehWA7d8JZkdnPzBx1G+TUJAGEMvo27jKf1zyv4craUwlq48CIqnvRaqilgoLp
	mAiTYAkbtkf/gk+XpMT231SkzNJhrqm6tsTU0NGrwNOv3jNw3lwelr+vuBm4s7rcwME0VsvWqfa
	mdM1/7gkJTAEivoh3aXR3dgWT9Dugxp9Hpo8y8mEUB70c/nxUmc7Lg42RegYeru5Pedj+ZwdE86
	VLVYNaZ7ixTOmWftjsFL3hrfymz2kWdTh0U/MR/2Z/69CimElnNE4uRJs6WME4PdZxmJoQFT4FY
	rPgMUY9arCdhp4iADblQC432Fw/ixj3eqII7vpv1x7Ws69QxCVQnQbJ0AYgi6fr7MTq1K00q3TM
	Nnu6j
X-Received: by 2002:a05:600c:a105:b0:4bb:bf7e:e264 with SMTP id 5b1f17b1804b1-4bbe2e64accmr11829535e9.2.1796288866953;
        Thu, 03 Dec 2026 01:07:46 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0030c6fsm63830885e9.2.2026.12.03.01.07.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:07:46 -0800 (PST)
Message-ID: <f47eb739-f42e-4d16-bd3a-14d7c92fdae4@6wind.com>
Date: Thu, 3 Dec 2026 10:07:45 +0100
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
Subject: Re: [PATCH net] selftests: net: nl_genl_mcast: unload drop_monitor if
 already loaded
To: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Shuah Khan <shuah@kernel.org>, Anil Kaushik <anilkaushikwireless@gmail.com>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261202-net-genetlink-sft-skip-v1-1-87cb0f64d522@kernel.org>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <20261202-net-genetlink-sft-skip-v1-1-87cb0f64d522@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 02/12/2026 à 16:41, Matthieu Baerts (NGI0) a écrit :> The bind_before_family
subtest is skipped when the NET_DM family is
> already registered.
> 
> On the netdev CI, this happens each time nl_genl_mcast.py is executed
> from the same VM after drop_monitor_tests.sh, which loads the
> drop_monitor module via dwdump, and does not unload it.
> 
> Instead of skipping, try to unload drop_monitor first, and only skip if
> NET_DM is still registered after that, e.g. when it is built-in or in
> use. The subtest already unloads the module at the end.
With this change, the test now unloads a drop_monitor module that was
loaded by someone else, and does not load it again afterwards. This is
fine on NIPA, but on a developer machine where drop_monitor was loaded on
purpose, the test leaves the system in a different state. Would it be
worth loading it again at the end when it was registered before the
test? If not, maybe the commit log could say that this is acceptable.

Anyway, the fix LGTM:
Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>

Regards,
Nicolas
