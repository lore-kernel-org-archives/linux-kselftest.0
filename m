Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318746;
	b=wIHP+smUmyBPjxpwjr7RtowhnqE0A8H0g0ntJbre3ev9/2V28xoW6kzx481L6QeZ7TKe
	 gS6uzo26k8lQDOsb4M6EqJUidxqavFtXMMqtkE7fwnXjf58D+AqEt0dpqJlT/0bkf05g4
	 7JcOu3W4EavT1CFgepch7WUK/x5/JFXOCUuL4lYsDHUMILSMeu92WReYnwKI9Hw4MxGWK
	 dEZ3iK7ptqu7iVLC9WRkz7HasxupnEB3KtbN+nSQq25jsTfeIlKXWQy5oQh9PjeyoR8sZ
	 Ql/SBn5lFWza/jBY2VN80dsJlTreM8BH9h0hPSg6KibhxWKeg/7O6z8dmZKz0vTdoNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318746;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=5LxoCbA2Gr7zMWipBYdTdW7843ayu3Ldwf7G6OmRMNU=;
	b=0HqUEK+VRSMjdauW6wtnLfIrIvV1S47ARB/IkWzDf4Q+ahP4ifJJ0wF9VgDvPoZK0ex+
	 dRyHZAPV8reS2X4qo/BJDKQMqhPwzDm75meksUlJ2C37BcoSVyUt7se1PLXaNMtkechSN
	 Wjx2dtKaQFGgmcTutGDehmwCA5/aZOyg3EgSIisrb0DioIISnqZWGb/VlT/jIeHadCvAg
	 r31cJGsQRI8gLp9cnQffxiTLxERsPeYe84jVsQpJAx+KxaqefMbMI+0AXuy62puVBKs1M
	 ZvrokRcovE2o/czliQxKGAbPksDjjjPYhC9sv2wPcaUQLPNZrTVdjK6i8w2YQS3/6Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=S+aQOFjO;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42BEE606A334
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 17:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42BEE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=S+aQOFjO
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so46349a91.1
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 09:25:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318743; x=1796923543;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5LxoCbA2Gr7zMWipBYdTdW7843ayu3Ldwf7G6OmRMNU=;
        b=W9Jdljn4LYwzLBpIkDsNHFmpBqJ/3PwdmeZcit1kEixNuT0kA4gX33SB46X/DtCZAu
         PqmG3kgJotvucr4FXcTS7ZZPSyrm56uTq+JPpVrvK7FnzoZonAloLcBXMx+K/ybmCZQw
         pq91CI15qbHSJLmqGhDROEK2gk9kRM2oKl2AO0yv0rIRtm9QcVoIuZV6x0fEr4vuGZFO
         QbBBzv4EqlmCvlO9ibMfqoFJDtH0eY184MAVBqCkIS+lh8O9u7yOr8YyhflPzn9fUYz6
         YuUG0kodEF1hch+2fj3eeBUz1Ey/bRx6uYsjp9L21PbGKdHU/4QhT2R6fwQUCtOphzUi
         hm3A==
X-Forwarded-Encrypted: i=1; AL+hErEvxEpDUxgyv28PNgDsJqCE6i1+1SS/sb+F44CcJhIXLXQw46zrNh32iw4hQEoe5TluaIzPaXAELZD+tTaat+g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+50G2SUp9fr4UJI8LPYMush2BQ4B/XD8vW+GUfK5f6mhUslXqH
	3LvmjiRyTR/7s0/L4G6pHaNa8HhkqjNbDnqghOvbqxeL/nExwBrxPaipigqvgMkTRkCq0dh8/xK
	JpbJl4zNyPT9rAxAQfMPOGxzb0FKuxJiuZyj+N4SyfJFbIh9h/pqe0vi1vJLJ9PAmCBQYyLeHF1
	g467eNViZI21r80h/dMmKfTszjlMidKtUnMkZM0efcS9HzUXibp2UJ3TVekBxrJMd7Wg0bp0Rt2
	RfuKh4tzoSYY+z4DnQEfI2GvncR
X-Gm-Gg: AZFdTZeCGzoClj8C5OzyMSsBwULcPETMZ3CFtcyHqKDtgSO3GWFZPEMGA9Ns+InkNNg
	+tiRP7Qqgay55K/kKFEn7wScP7+KvHwZoe0xE0W18Ut0QW3eYLxe8l5RHCPZGIDxy9wI33EgVqq
	EWi4lvWX06SlPGnkGkDBpYQRaRBniyZdsR4NaupnlXiUHpRbY3wpkf80KqE8dVTNEh8k+186VOn
	Z5Tw61HtTKP3RNvpMUaq0wHyVU5QKqVI05EOuFUweWVPEwypb1sKKRU37kg6YE+RBb7ZU9QcUdJ
	KYLLFlJlqnY9e/edIROJkNI2sDA6mY1coALNyx4ot2+epkktcU8pw1b1S4N8eByOhgjHSkaTcs9
	9+DWxHfkO4yku5czCd8+9OPzq/dUrBGtWE5fdYr7FauL0tBuIy9BXbs0HpBNre6e20wlcDWgFVp
	NE58MB8or/rt9eBx9k9obAYxUqlkGq4wTs0szIuHIE8h4=
X-Received: by 2002:a17:90b:2ecb:b0:3b0:e2a9:3466 with SMTP id 98e67ed59e1d1-3b41c98a1d1mr39574710a91.16.1796318743397;
        Thu, 03 Dec 2026 09:25:43 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7853d63sm2244424a91.7.2026.12.03.09.25.42
        for <linux-kselftest@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 09:25:43 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdebc913d7cso53277a12.1
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 09:25:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796318741; x=1796923541; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5LxoCbA2Gr7zMWipBYdTdW7843ayu3Ldwf7G6OmRMNU=;
        b=S+aQOFjOCirlcvcv2wDe88IhYwsuZCdca271seqEOOe1BVcQ0z5+fkdAVhe9br7jDe
         TmrW8IJZi1wUgsbHogXx+Bn994VCQDflqcQjOCaniNxBKrhLCbqjuIa6WCRSG00xaeZa
         DexC941AGsLp9XZgWFPqSzSgo8xtjIl54MmJM=
X-Forwarded-Encrypted: i=1; AL+hErHSx8uw4c/tjLcgC+9/oDr/VH9TQuJl5mNdgmJiETNntfEmj9cRO8pmRLP4AkOUNmemog23ZjXoV8RK5Ct5rd0=@vger.kernel.org
X-Received: by 2002:a17:902:e74c:b0:2e2:d834:a40f with SMTP id d9443c01a7336-2f03f0c1a98mr432412875ad.9.1796318741453;
        Thu, 03 Dec 2026 09:25:41 -0800 (PST)
X-Received: by 2002:a17:902:e74c:b0:2e2:d834:a40f with SMTP id d9443c01a7336-2f03f0c1a98mr432412635ad.9.1796318740983;
        Thu, 03 Dec 2026 09:25:40 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1215d7sm220236865ad.65.2026.12.03.09.25.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 09:25:40 -0800 (PST)
Message-ID: <2d5903ab-4468-4ef7-b1c3-bebc25361980@broadcom.com>
Date: Thu, 3 Dec 2026 09:25:38 -0800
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
Subject: Re: [PATCH net-next 0/2] net: ipv6: add strict RFC 4861 6.3.6 default
 router selection
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Hideaki YOSHIFUJI
 <yoshfuji@linux-ipv6.org>, David Ahern <dsahern@kernel.org>,
 Shuah Khan <shuah@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>,
 Jiayuan Chen <jiayuan.chen@linux.dev>, Angus Peng <angus.peng@broadcom.com>,
 Maoyi Xie <maoyi.xie@ntu.edu.sg>, open list <linux-kernel@vger.kernel.org>,
 "open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>,
 bcm-kernel-feedback-list@broadcom.com
References: <20261130222631.1786545-1-florian.fainelli@broadcom.com>
 <20261202082914.GA2477721@shredder>
 <55909218-9209-46f7-a7d8-8c988702bd72@broadcom.com>
 <20261203080808.GA2943151@shredder>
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
In-Reply-To: <20261203080808.GA2943151@shredder>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/3/26 00:08, Ido Schimmel wrote:
> On Wed, Dec 02, 2026 at 03:37:22PM -0800, Florian Fainelli wrote:
>> Thank you Ido, is the AI review going to happen if it is not in the review
>> queue?
> 
> I see that it was already reviewed and currently embargoed:
> 
> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130222631.1786545-1-florian.fainelli%40broadcom.com

OK, what does that mean exactly? Is there an explanation of the 
terminology and the different states available somewhere?
-- 
Florian
