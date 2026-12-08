Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701243;
	b=oYIiGuZb/Eq5+7JMhyYcTg/hCGy8lgjADtD7s48OwRO326ZoKkL2MqoH8vIySrfKJ9gj
	 6Nsx5PCJdUhccp6+Bqb74CUgSXIs+ioIiZ1MHZ2h0fl7mHdDAIZNNNdM0K53FJPElCXmE
	 ENHiKuLQK4UQouYi5fmgS3Mw0Huzrp68X8ZuCwJFLAwHr8TE+Noekg8VCVWLnQutYYkvF
	 U0oHtlQVkhjChTqiig0AaPcjIHHkCbrRSXdo0sF9S8sGPjQoIwzJNMkQYOTu4U3X8TRxk
	 a70gWwtgrB1sZ9ehjqfXKsqMcRm6Ya76u99bGxe8OouFpMYXio35ccDq9lE5VsXgmYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=YmSLW2+iSbYfjPcb34TGCDZc5DlzCGJaugQKB/iyjMU=;
	b=Q5PwIoOvJpiDiwRLpds5iwUqLWi3/n643mb1pirRo4Ttv3tS7YBNloWK5n/pvCuGAm/2
	 SOUWXq0DHSjLSC2EG+262uwPkHFO3/KVEprkJ438TQsJdJrFJuy4rKUDwY4n/90rNMv6H
	 omxXTvxzkHlPHJGUFc1orz1nK2o6Z4ldUSykP4lBbb5RcbMeULDhziQ9gASf0zdsdpS+3
	 qAb7TxG03Z0zHdCVjnzMlVPl1HDxH9I6mxQ1TNjLE6eD3VDXqRfnpUGlxXk+OoE+AzIOn
	 I74wfhezgnzJJnitG4n2SDZV9hLwmU2/8soFB2iWNOP1DzX9dQrEN2R9KveXKTeBjRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTneUBxA;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9047606A31D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 03:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9047606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTneUBxA
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso5077122a12.3
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 19:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701241; x=1797306041; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YmSLW2+iSbYfjPcb34TGCDZc5DlzCGJaugQKB/iyjMU=;
        b=TTneUBxAVfUpHfNDgstW473FLiE84ZjzHn8Bew4noJxzw659PQ0siaa6rNQWZy9yAj
         LMh3M95EKsEcK4mbC0y90XDbbipMD5f5J8mlKA8sQWL5aGxX+s5bPffXJqOJPwbj96gQ
         IcTjaw3nNEXp5v/gQfgLHbZPJq1tjmHuwO+GMbeF8v9zQFoF8vLiVd60ccg2Pwp+5hk/
         ZIkCLrYyxnUtbMXUWdTHU8jwdSZl5pmZAWa6f3rnKjPIlYSVMPYd2dE7CWCvatboe9wQ
         mrARXbBbq/vf2RKYlFn0XniD12brzdkOK0MxmtHybI7wKxlq7QQJfHl26ZEdV8mmWsxY
         BRcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701241; x=1797306041;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YmSLW2+iSbYfjPcb34TGCDZc5DlzCGJaugQKB/iyjMU=;
        b=zk4dxGTJwjNuTbi9ck9fqdyr3oNQXHpGhXUmbLzDUb4FfDn1iDlFZchfV9f+A5plKC
         2OFTsM3w3n77ThjPi4pIL13QSbMcmJBApbS4s2iGaktOaM9dymH/loQTvtA+Cc/SVRaE
         r6Zbka68yyuLOZhkTOXXdamB6F+zlj0dn05Z1W8NW1kNRARl23KxdaEMCwAnxgYK2/UY
         KTnjZDCi6QlrDPQDy0A3CmcMAUKrWoT/TK0/ckimuz6xBK+b5F7nWJdm4Ge+kKqJm5hr
         tmNoN982E/+FxtzmmIpK+etCzw3nBBNNMgEMuyX5Sf4NHkbjsg/h1Uk1ciMXQevQzEkD
         UjOw==
X-Forwarded-Encrypted: i=1; AL+hErEoudierR26SKjxdCXo67Grium8aF1mtSunt6qa5C6RsiF4d0PiaCdBvVKLCuPeEdFwR0WZ9JWxTLjfZcv+Npo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFE1zDsiSHU5LSfjAE7OtkKcUzOJmSsEp95K0Gg3sWvPlwz21vx
	Rf+uHYkGLD4/FYn9Xek7YLEYM1kHm+bcG159CcEXbtHrvHzuwSj7SH1j
X-Gm-Gg: AZFdTZftv9du3q7IBpHWpRDtd/CcLJiwRW/PtotMZJFamBraoZL3mx1PJFbWfxnYZP0
	ZHYPR2WSfuScHEAPxMYVk/MWDotGZGY49KcQx3gklBa6pbXO+CCfDwDxH8If818NRyBUw8OEm2h
	jQhsmb3GjQNI1t3AXscR3ul5MVcUCk75J5pEkBL41W/BPtQoX/mwvb1T+2d+fz8OxWTRtDYAi7L
	HsGM4l/iDUeH7C5ByWltiuNWm3Tn3UKd6csg3iVgZafW+VfK2yr5IZxQBBczEGwfZ+zTr5+GRe1
	Jb2Q676/cfgkxh3xhCOKHj2zu/WkN9txrtcc4VwXq8KeeXXM843QmNMfOqmRfRWAXJQjXa/bFra
	vFbeRcE3azbwoA/93Qc2an0pguko8TFGsm1+qJpK5wG1Xy6wGVeoVJF3pKYlPIAX2Llino+DZHF
	1XCbu69D2RXJuH/bMu3X0NB8r4rw/AN1oLuBPiaiHELNqJbCI0LxSBcsEQoRMamWLp4FH5o4vQI
	I8l9ScV4gfCjEV5u5H81M1nF61MgwiC1iwzoY9kBi+3FHC6GldivP9iw5qREW06jKmLLCSEFTWs
	e0ZkuBxI/pwQ1QNDlAZvisn/aZbUtJpQer5kl8Pv9oXLGddePOKoUy+CZnn09QcHerGtsLXBUg=
	=
X-Received: by 2002:a05:6402:c9e3:b0:6ba:1347:5cd with SMTP id 4fb4d7f45d1cf-6bcc04e445dmr6442875a12.2.1796701241194;
        Mon, 07 Dec 2026 19:40:41 -0800 (PST)
Received: from dau-home-pc.. ([95.139.238.191])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bd749898e2sm45452a12.8.2026.12.07.19.40.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:40:39 -0800 (PST)
From: Anton Danilov <littlesmilingcloud@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	davem@davemloft.net,
	horms@kernel.org,
	dsahern@kernel.org,
	willemb@google.com,
	idosch@nvidia.com,
	fw@strlen.de,
	u9012063@gmail.com,
	mvohra@vmware.com,
	matthias.may@westermo.com,
	mazin@getstate.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v8 3/5] ip6_gre: classify the inner packet once on transmit
Date: Tue,  8 Dec 2026 06:40:08 +0300
Message-ID: <20261208034018.216108-3-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179630154116.3146.4207161011188835860@kernel.org>
References: <20261202123613.1708463-4-littlesmilingcloud@gmail.com> <179630154116.3146.4207161011188835860@kernel.org>
Content-Type: text/plain; charset="utf-8"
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

I kept the patches separate in v9. Patch 3 fixes the length check
and passes the inner protocol to ip6_tnl_xmit(), which then inherits
the hop limit without walking VLAN tags after encapsulation.

You're right about the intermediate state: patch 3 still leaves the
native ip6erspan dispatch, truncation checks, ICMP error family, and
the shared MTU floor based on skb->protocol. Patch 4 switches those
decisions to payload_protocol. I narrowed the helper comment to its
header guarantees and explained this split in the v9 commit messages.

Thanks,
Anton
