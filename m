Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417654;
	b=4gfKY/4bqdqhVocEIBbvBap8MdLtZUHRpmDXYttiZ6sjStd9EpnSKpmq+3NZgnS5txy+
	 TFoDlJf0S8omU258KQPAlWpP/h8V2jkqxC8/aYIKbOMf4xGZXWYK4iOV8bAKmImHSIv8L
	 ApLwBh4crv1NcYvot0XmEP/O0tjFoXYo/fXGAP77Z3+UX4NfGyJVO+OMynY82LGjIgLC8
	 I3U4IZXOajox94lD6EV/70HURDaITlcJp/kWfUWZL3tp09maC8NBJfox2mvwmwHKifFzX
	 kOPOiEzHK3FW9aZwUfwi8fQVxnhAJ522BE1jWzldWa70zauOGfHhz0yfqXTDkSwp4tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417654;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=IggZn1dEEIfal41LUwTv2/0XnBTyEo9hl3oRIMcH9AE=;
	b=xG/qzGY9tuGqKFf6curLNdn8t0gfzGSgdX+Ii3tqoUrYiW4gZGLL4mdTI9OCM2zM4i8t
	 Y2XITMVNgpzVMO9W5piRLKpy4zuUgdeTy/lekLjMAp/R2UrHCSUq69IXQoewqqD8FTzqr
	 istJnw5nO6GEM2e5twfbhSp1VxmM56LgijPBfjYMa5x5w8pTiaI4HhKL9tHIkGbo/iBx1
	 1XxSg640jZsbNs5y5B6NseyWA9/U/y4OKDEkrVgvdHHgfKZothIjl0emcmcGKO8AwQ5YV
	 3hdEadW9t6FkOWLvUFw7jphKA6GyKfvyn1UD3s9FrNZA+IKVVopaJHuvwvgL8gi5wxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LewhiYge;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E4A4606A32D
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 20:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E4A4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LewhiYge
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so942912a91.0
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 12:54:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417654; x=1797022454;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=IggZn1dEEIfal41LUwTv2/0XnBTyEo9hl3oRIMcH9AE=;
        b=yz2woGjueGMaqfZZfq4vUFAl+eaqjEjF++85Y6H2EZ/FM4fFG2mGZwowoFrGPyV6VG
         4jo6xiwbi0GoetWe6jMm7akAOSw8xy+Nu05vMSdETJsvUJOV6eANR94kWIt90OL5+A8y
         MgfXjeAgG5SiMO/0rSYlvVcDTDMcckJy+J+naaW44rJjb9UC7t4+kJyIR4WexitnKNnb
         ndZ6L372mI6N4yDNCY/for/lWWlux++uvjeHk5rlqNRt6ff8ihB3iS1Mo5jr6Nm2o5Vj
         HmxrAdHqXma3+gq14Um7zEn/FpQWVr1QW2P5jQ/4nCz1+KpDwZpmUd3emwXq2LlEHzyr
         UP0A==
X-Forwarded-Encrypted: i=1; AL+hErEJX46fwG/Ip8ZRBayZutxMjHnCbRd44qv8Z0NXA9yAPZ3rC4I2Q/XHymWV6wTKxylUz4MF0ezLIdsI389ob4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWBChzs0JLrnMmPwjxQ9SahhlvJ5Srwkzt1/kKUmR82sccpQyL
	sELbxz1ymq3XnAwBgGFqVWm/mQw/bALr4VvPAstgMNW2wsCIdC43io7v3riM2DpJUFEnoD8W5rh
	oCyak53ShpZfPueUkPrwinRgjjYmozTJpQ7ifXZsU9tuwPeCMVOaOd3eKzmhEo4HgRyN+32bVAu
	8S1Q8snlE4KFQ6t/dj/aDYKHicTGBc6GA7NaLukQm6FSNDfPI41/Hd+4cP/Lrv48biFD4PJgFKB
	lgfzUtTRIxpRMJzkgczRdigR6Xi
X-Gm-Gg: AZFdTZcZLCSONrjNqZhPT0DRTATjsqsc4nvoFEMSUyGoisssE1EirMkAoq6xqDyMdBB
	b15s8ANQ6QIDesxZJ7IJ0QgVPiUDbBsiBp0d5jth8JL22/uLXuhJGCBXRO9J8KFYeIk2YJ5h2ec
	utJlXp5xvdpmUOmkMj8oz/A4G3k4Sd7Jl6fWHQvUPb5rfIhLIsYr93nuyO06sXqm9QZ3nIKF7xb
	NjvUASzk1s8Sj5ZldV5gqYuSCseQY8q+pF5I7zq/qT1hnHsud4KQmaM/hVrUSiahXIu1xxNFTk0
	6pppB+6SUzPtzBX75gwrKlC5qvMRvFXYmkIhZdcK0q86p3/vZcCzQoC0NsOz4mV8InnxuIGsTW2
	C50t1vVln2y7l9lVvWsN98bWKeL3rCQxpBxMtc8We1mh+FyhUtT17Lz9C4taR5gAIW3HVpLdCGn
	i3PblUmssXCVH5/H08D5vieyTTCfzJ0S+eJ7HWRrZO
X-Received: by 2002:a17:90b:5292:b0:3b5:35eb:5e86 with SMTP id 98e67ed59e1d1-3b5e06a4d05mr2854148a91.59.1796417653633;
        Fri, 04 Dec 2026 12:54:13 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5ddb91193sm2339813a91.1.2026.12.04.12.54.13
        for <linux-kselftest@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 12:54:13 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921d32919a3so32801616d6.2
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 12:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796417652; x=1797022452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IggZn1dEEIfal41LUwTv2/0XnBTyEo9hl3oRIMcH9AE=;
        b=LewhiYgeOsUxRtAbkcv/pygQUterDrfBxu3JoKbnMy1LxnZdmMJLbAAuvRWrxCbl5l
         1F4PMvwBP9v66f70nhvE5VXdQR+Kcafb9H0WiCugu7uBbdSwFYvxfbml/qwsC0JD3xVT
         N3L62KloS1XX3kyz9DXJxgNA7A1XrxHTEFJwk=
X-Forwarded-Encrypted: i=1; AL+hErGPXqBQh09QI7d8HYrIToOPy+E0GPS1U6H8yQDha2+PXOwxZ/DpyYLPPyFD2tyrCraicU2IuBzYttPU9endyV0=@vger.kernel.org
X-Received: by 2002:a05:6214:2b81:b0:921:1ac1:34e2 with SMTP id 6a1803df08f44-921e269d0e2mr55972936d6.24.1796417651922;
        Fri, 04 Dec 2026 12:54:11 -0800 (PST)
X-Received: by 2002:a05:6214:2b81:b0:921:1ac1:34e2 with SMTP id 6a1803df08f44-921e269d0e2mr55972496d6.24.1796417651311;
        Fri, 04 Dec 2026 12:54:11 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a2469sm30933886d6.33.2026.12.04.12.54.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 12:54:10 -0800 (PST)
Message-ID: <093dd092-0af5-46e3-888d-a897dc0b493c@broadcom.com>
Date: Fri, 4 Dec 2026 12:54:08 -0800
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
Subject: Re: [PATCH net-next 1/2] net: ipv6: add strict RFC 4861 6.3.6 default
 router selection
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, yoshfuji@linux-ipv6.org,
 dsahern@kernel.org, shuah@kernel.org, kuniyu@google.com,
 jiayuan.chen@linux.dev, angus.peng@broadcom.com, maoyi.xie@ntu.edu.sg,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 bcm-kernel-feedback-list@broadcom.com
References: <20261130222631.1786545-2-florian.fainelli@broadcom.com>
 <179635843084.3146.1303610985327893701@kernel.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <179635843084.3146.1303610985327893701@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/3/26 20:27, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 9 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 4 · Low: 5
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The commit message, the block comment over
>    rt6_strict_router_select() and the sysctl documentation all say strict…

Right, the wording was wrong. Strict mode ranks a router without a 
neighbour entry below a reachable one whatever its preference, which is 
the opposite of the "assume reachable" rule that 3630d40067a2 implements 
from RFC 4191. v2 describes the mode as RFC 4861 host behaviour with the
RFC 4191 reachability assumption turned off, in all three places.


> - [Medium] The commit message says that with probing suppressed,
>    "unreachable routers are recovered through round-robin and traffic-…

Agreed, and the commit message claim was inaccurate: round-robin and 
traffic-driven resolution only recover routers while no router is 
reachable. v2 states that a router which is unreachable while another 
one is valid carries no traffic and is not solicited, and is used again
once it sends an RA with a Source Link-Layer Address option or an NS.

It si correct that probing it would be harmless while a valid router 
exists, since INCOMPLETE ranks below VALID. v2 keeps probing suppressed
unconditionally to keep the mode simple, and documents the consequence
rather than hiding it. When no router is valid, a probe would put the
probed router in INCOMPLETE, which outranks the round-robin candidates
and defeats rule 2, which is why it cannot simply be left on.

> - [Medium] In strict mode, rt6_score_route() returns RT6_NUD_FAIL_DO_RR
>    (-1) for any gateway nexthop whose neighbour is missing, NUD_NONE or…

The mode is meant for netns whose routers are learned from RAs, which 
are never ECMP siblings. For legacy multipath routes, v2 documents the
behaviour in the commit message and in ip-sysctl.rst: a sibling whose 
score is negative (unresolved or failed) is skipped, and otherwise the
flow hash decides, so neither the ranking of INCOMPLETE below VALID nor
the router preference applies among siblings. Nexthop objects keep their 
existing ipv6_good_nh() behaviour.


> - [Medium] The strict reachability rank (0x100 for INCOMPLETE, 0x200 for
>    VALID) is only added in rt6_score_route() for routes with a gateway…

Same answer: the ranking applies to routes with a gateway and gateway-
less routes are not ranked, so they lose to any gateway that is 
reachable or being resolved. This is now stated in the sysctl 
documentation and in the commit message instead of being implied.

> - [Low] RFC 4861 6.3.6 rule 1 puts routers in INCOMPLETE state and
>    routers with no Neighbor Cache entry in the same "unknown or suspect"…
> - [Low] The in-tree documentation and code comment describe value 0 as
>    "upstream default router selection" (Documentation/networking/ip-…
> - [Low] The sysctl is documented as "strict default router selection" for
>    a CPE learning default routers from RAs on its WAN, but the code is…
> - [Low] The block comment above rt6_strict_router_select() says that
>    ranking NUD_INCOMPLETE routers above DO_RR keeps selection on the…
> - [Low] ip6_rt_strict_router_select is read with READ_ONCE() several
>    times during a single route lookup: once in ip6_pol_route() to decide…

- the documentation and comment no longer call value 0 "upstream 
behaviour", they describe what it does

- the scope (every route with a gateway, not only default routes) and 
the INCOMPLETE rank (a departure from rule 1, and no rotation while such 
a router exists) are documented, and the "round-robin" sentence now says 
"none known reachable and none being resolved"

- the comment no longer claims a guarantee under concurrent lookups

- the sysctl is sampled once in ip6_pol_route() and passed down as 
RT6_LOOKUP_F_STRICT_RTR, which also drops the per-candidate dev_net() 
lookups and the rt6_probe() early return.

pw-bot: cr
-- 
Florian
