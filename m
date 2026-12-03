Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290298;
	b=tqGQ3YzgX9ZK4IxgrHrHL1xFg+cUrQTVt/BlwUq6y+wXfoDuvFUvGIzV3hiP2ljyJdYi
	 SjtvVYN9md2QHW4Os2eDHqePFmWkMeG6LlbohA3v1PIhqndr/wv/UjduQRAimLtRbSJ1B
	 aGRHIh5lfo1+Y7Urhmt4sBJBZolyWJEe5rfUdAXgbfs/sMH0WJ9J8+BOYYhUujUaBt6j6
	 4ezVObsaK6POIEw321o8LdFpI7vuSBFXlDPD7fRfgxTzpF8/EuGyqBidfUyXc9jWyvtQr
	 vZspBCl0M3c/kziN5Z3Nk4NtCqzoOOxi9p8nzATyVM1t4C2P8fN+03/Ebs6vKAIXXkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=vl0DkdeFvQayNfq+2sWPkgzjAAWf/t9ndmJDlkee7Mo=;
	b=4qozIVSElTfOVSpscUpBdPRHRvAd0/ft2s4P4txtJbB/x4lK3QTA+lfzF06jLc3bU5OB
	 fpkMmSvvlakODxb7nTlxZD197w/0flqPi9xUAb65cwPGVeDYVK8O0CefZ6ZuIiGrE+vDd
	 dlyWVBubm5WbYqJkWefRPVpLgrvZPb5HjBpif0koiV8iG1+Sm/zalu6Vq7MVu0hZIAryS
	 BA9tP/D6wydN+wtrJQnM6BesQMv2/1B1VCtK2tOsYSV4fjikaWN83K6oLYxNccFxO36W1
	 /JUTKOkByiJXeQJYTMOiw+wFe+qFI68QwyczN+F8WoVY2ypZcLSJozPvb1uf/TzK5bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=hOmLyGGY;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0D9606A334
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 09:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF0D9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=hOmLyGGY
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-49083b985d2so915219f8f.2
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 01:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796290296; x=1796895096; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vl0DkdeFvQayNfq+2sWPkgzjAAWf/t9ndmJDlkee7Mo=;
        b=hOmLyGGYPvss/4yLprVUoDOokJaxeOjqW9UQKL6TCnP2ZpBypqPOjuaC7XMwB0lOHF
         P7gQzq9bue+bpzQcXnAOWCV2dRdkBg8A2gp1C1Se88G6InfmYH7mM2xOfkZ0HlJK11eG
         KCKlSfMpl/KlbcqkoZ2NuRFTBRhUXlj+swKWzTU7Cmg/4x3/jj51yIh35GnDPoD29G+p
         jYiNfqlKKYoZEPUir4maluRswCdvrMD5Q0amqQTftCAS3/o52XOk0hqKUV7z5bmrFjfT
         Z+kSQv7UEZ4vnpGy1cek5u5/2FFFkONr32vwSLFCWErnu88pMXpwv865W79hDqTSAVdv
         SigQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796290296; x=1796895096;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vl0DkdeFvQayNfq+2sWPkgzjAAWf/t9ndmJDlkee7Mo=;
        b=V/N18Zqqk2vQDcrV2Z01aR10nVC1SSxc7ZHwK4+ZbyY1ZRBUH9DAzUM7NUeFUQgSx/
         TsHhb/Af+XM7cEsOkT4tB6VFsr/h1zysOxdqqjWLBfEz3ngdfWZO1G6WYx0iSwSEJbTA
         nqhdOEipf4tonx5WV8p++vJav9jsCNzvFWTSVq1TqR0ItTyBPBONF6K3zvbJLnuNUUVR
         fNB3nnl9p2EBX41/hr4aKF9nEaGWMQas9fkxJFMU+sP+7g4PuqnNQmazo7CiTlrT3IpC
         9Qb0fKq9ORmYxbEYltnJqBEM+FKydG/kxWd5g7X7OUDcDNgLaH3f1g46+yUjCSFj38X1
         DD3Q==
X-Forwarded-Encrypted: i=1; AL+hErFjihztig4OWd7qgaQF1EVeMO4mfiyNqoikC/4freoAsypHpS4RoNv9+tq54zVXJ4Mc4FFvvF60xMlDy3pCrnE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Df0UuCwd/AnJYX32tn538Q2BZ/doTuTiQ40KzrUTiBz0+rgyq
	3ya82ogK4E28Qt59hE+e5y8tm1xZEKL56N8ZykrfMpvpd0TWMwKLLP8h+W4q6uPmJ84=
X-Gm-Gg: AZFdTZe0couMvpYr6eE0gBtPsqpmFpC4PfOiNk9KklQc+Fvaf5y0OASCx6f45TQ2fbe
	QLE2pPQrxNp598DeDrBlqqfEUVOUovxVw4OTw1zAu+eYALc68SbaeQu/cdYL7tUc/tA6rEPC0yC
	1TCDUbT3JH3o+oGllIVH+QPj42R1dwJK5RKTTJWQGjiv52AyXGqzLovimhaB19naXCfoDMz9NL9
	7LXSNgGLym0+pADtZR4vNH5NoMMGO//jsXbv5EIJxLqZXupAUR+UiSTS3ZGL+/8fU6keCZppSs/
	3KukWJxXRfSMUFODELrmh2A51peJrIX/lYghqFM4PkN2Vtz6MVtIv4H01q0tsgtHpqJECrqYzAI
	3uthtTdsMEP9R/Y/Te4RK/vfVxNi0gkcc3fEcfezN7ITD14gJ8Wc+RqqQznVwwSMyMXED8xBMKa
	UB56fe9MWvqrPPv9zB6st5oit3nYxRhRk1+wsLWKY/0lajlUAyddJb609mqLMLojDmnesIdb+ga
	MWVUTDsxnNIxqSC/fnzPhycBLItavGAL0mFvrRkcXs9p2KBwxakf/vSzC8VnbIWEBw0IbtDs7p+
	mrBqeYJdzWqBFHXpqpeRz0uP1NuxmDUdn1GP6uCkjs9P6eQdmXKdrfjLvoY5j92NTfVXXnEOIMx
	D19EH
X-Received: by 2002:a7b:cb42:0:b0:4bb:b631:92e3 with SMTP id 5b1f17b1804b1-4bbe2ec4eddmr11645135e9.2.1796290296127;
        Thu, 03 Dec 2026 01:31:36 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe007079fsm63500015e9.15.2026.12.03.01.31.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:31:35 -0800 (PST)
Message-ID: <273c02a9-4801-48f3-9341-2b115629d6a1@6wind.com>
Date: Thu, 3 Dec 2026 10:31:34 +0100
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
Subject: Re: [PATCH ipsec v3 1/2] xfrm: advance the route generation when
 policies are removed
To: Ralf Lici <ralf@mandelbit.com>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
 Sabrina Dubroca <sd@queasysnail.net>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <cover.1796200887.git.ralf@mandelbit.com>
 <c8dd9a89e7a293b30f69b12a8b8888e7bb47c241.1796200887.git.ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <c8dd9a89e7a293b30f69b12a8b8888e7bb47c241.1796200887.git.ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 02/12/2026 à 09:52, Ralf Lici a écrit :> Only xfrm_policy_insert and
xfrm_set_default advance the IPv4 and IPv6
> route generations. Deleting, flushing or expiring a policy does not, so
> a route that a socket cached while an allow policy without templates
> matched its flow keeps validating after that policy is removed, and the
> socket keeps sending in plaintext although a policy requiring IPsec now
> matches. xfrm_policy_insert also advances the generation before
> unlinking the policy that the new one replaces, which can still be
> matched until then, since the new policy can be linked behind it.
> 
> Advance the generation once a policy is unlinked by a delete, once after
> all policies are unlinked by a flush, and after the replaced policy is
> unlinked by an insert. xfrm_policy_delete also runs from the policy
> timer, in softirq context, where the IPv6 bump, a walk of the FIB, would
> run once for each expiring policy, so leave it to a work item, which
> coalesces the expiries into one walk in process context. The IPv4 bump
> is a plain atomic_inc, so order the unlink before it. Socket policies
> only apply to their own socket and are left out.
> 
> Fixes: ee8372dd1989 ("xfrm: invalidate dst on policy insertion/deletion")
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>

[snip]

> @@ -2365,6 +2387,16 @@ int xfrm_policy_delete(struct xfrm_policy *pol, int dir)
>  
>  	spin_lock_bh(&net->xfrm.xfrm_policy_lock);
>  	pol = __xfrm_policy_unlink(pol, dir);
> +	/* The policy timer calls this in softirq context, so leave the IPv6
> +	 * FIB walk to process context, once for all the policies that expire
> +	 * together. Socket policies only apply to their own socket.
> +	 */
> +	if (pol && dir < XFRM_POLICY_MAX) {
> +		if (pol->family == AF_INET)
> +			xfrm_policy_bump_rt_genid(net, AF_INET);
> +		else
> +			schedule_work(&net->xfrm.policy_genid_ipv6_work);
> +	}
With this, an IPv6 socket can still send in plaintext after the policy is
removed, until the work runs. This also applies to a hard XFRM_MSG_POLEXPIRE,
which goes through xfrm_policy_delete() too. The window is probably short, and
the selftest tolerates it, but given the nature of the bug, I think the commit
log should mention it.

Regards,
Nicolas
