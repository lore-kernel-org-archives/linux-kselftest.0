Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796254648;
	b=XNQN+2HfxPCaAU2GmItOdbuZtyqfRtUlVzAU88g610N3JyQvX7ZgU7wJ8UV9/CF9hJ8f
	 3o/bS6+DjaVNZ7gMsB2pA4eXdyKpH3alDbEn50qp8c/WeQjRS7szVYt/5zOIke2M230qL
	 jeCRDXgfyoOnwD/m2aTPqCwj6CCB5IePtbH0PijBYAr9e/o0jaIUSLfSo/ayHzXFmSApg
	 +xpqn0Yu2IocmjMXmfdvotlcY5nU04sWjKCzcP4RnY7cXfM/qZrLH1t4Nd646ZFANMA48
	 tTsc73JxKQgw58ujNWS7F8D47PJrVaG14WbLhifm5rKgeNzGAxue9Aa9t4gieyCgEsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796254648;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=jkj84597nOoEKgVNqqI0GkweMB8GmTc1LwEoFRdJPns=;
	b=CIbV85RUeWSSRQlJKauv6Ghos3CrWrAIfv4AynFZQ+9bO9QNoJIlk3saelpaf0R7/iJA
	 avveD+/vH4QANF3/zH0jznWQrExrnZVHSsL3QWPOjsv4rtViGjyy26K2lRl4BwX7fDHZh
	 JZQSPwzF4kD3bWDW6prhJP8Zpp6nRiHhpYen60j9g14HQsanNQgVf2UplAGdL9nFl4UfA
	 w7X4PnPxXsUkkojSVi2cahaoS4gHe7Qk2FTFu51Pb4mi9r+FczdVQbEnbMijYxHMRZcMB
	 spoYzKzc/M9CR3EMEpGchZ48aMR/Dao+7PXoRGNCAjDQWto3hZYrMh1X1lh4+ER9AFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XVd5zNAy;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F76A606A32C
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 23:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F76A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XVd5zNAy
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-cded697ba49so2816501a12.1
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 15:37:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796254647; x=1796859447;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jkj84597nOoEKgVNqqI0GkweMB8GmTc1LwEoFRdJPns=;
        b=oRVnv3vFhioieehwgNgaMpd8UtvOmIbSlca5is6pQncov12NSWTjOMnYO8Cuv/sqd2
         8oOKEBdAzb6q9ccXK8w9Wx1II7Uj8i/UPBOWXh7pyUVElWVl7JBRJGGEN87QoT/P0UXX
         dsVHcoEQ7iVXSi8g1tdzjcow1GMAE9KparrEr1Kq/NS3PX8kZymvDJaysxFe0veZu2Lx
         hp038WyCHtSfDo5BEIaJERBk6ystPVNoIR80HWW6WdanQ23UIWGRd4tmqHqW64qeO0+y
         pea3nGYRyEnP+zORwG6uNI7DnHPZdWeAfW5Mgh8rYndypml7zkPtjxB/cV08+fHCmAOl
         d5tw==
X-Forwarded-Encrypted: i=1; AL+hErFedXMmxmoCwzeC7TTs19g+yJSn2Kx00Goz/GylWpC77XY/VHmPltd5pg/IwWhPdjtNXrFFieUeiaUXqGFtdy0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZdrXWUV2H2UGoLSsd7puq+aUNxrAVx+z1SK0PdZSYXiaZzisV
	e3EiJBRbUicuphexBkN3nL2kvnkogCzKeBgIp6vcEmjfWP+Cd8sidRzAhZNAsT5PZthGu6lt1AM
	x8B2T3oyQub56qicu8fm1YFXfaCqrTmw2HxKNcsaBTUW4cACrRleT2g0sMqFv89ibcHjQRGh10E
	eNC2Im/8bJkhXKjkdgj8YNt64wxyeVHyxYfWTYhd1H3hjkHTAWxJXPCzx6QOo+U1uhHCeMmUO5W
	Auc/j6SJ+rKOiwgBu7vIKEb+9am
X-Gm-Gg: AZFdTZcJpn32VnTlc8gkTLJaWmxvIJTnpjc8ly7NR8LCkJ8XAwg39YIR/SMu6t4FDi6
	2OC646TTunqBd6eGuVu0BymVQUTbOQjMV0Ttd6moJ6vbE5ap71+w+12rq65o7nfiaik5EOF5T+x
	WRBWrjkWwlP/RFWCetI0oFJDqXUOrSGXuee61Qmi5XVzPDbIPdNHuJlEfYcsfoKOlQ+B5NHGTWb
	l6HnGktTnxqVoB40IMnt4e10tV3Q7O75gZLPGTVSusCcF1ZW/GFu6GPiqqF2MXGNEkmTXTzlyUE
	7HqYMrgEpsW8zRFWORkeJE5SxekHqkHhzm2QZBOWivmWeYC1v1Cx444ht7x/Ct0D8KoWBgSJSxB
	lH9EIXPUPnHcviN//tCRu2akgYR0V0vQ+yESFv8piOGcOZlc6mXf0FORNcB4obu8oUAMNup7+8g
	EjEknZGWwbLzIP9y7xLIadWW0JOSzTcTUFkV/yYAUM
X-Received: by 2002:a17:90b:268c:b0:3b5:32db:11c with SMTP id 98e67ed59e1d1-3b532db0430mr22026218a91.12.1796254646741;
        Wed, 02 Dec 2026 15:37:26 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c72f63dcsm623807a91.0.2026.12.02.15.37.26
        for <linux-kselftest@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 15:37:26 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2edd25534afso119726545ad.2
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 15:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796254645; x=1796859445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jkj84597nOoEKgVNqqI0GkweMB8GmTc1LwEoFRdJPns=;
        b=XVd5zNAy5jCtgyAeb+TB1itnz6Od0MmRLmrsljBLvAGG8/d4uuuNLqzY7jSELp0+pZ
         3iPUErF7OIoiZ6xSDQdebDg1eWBhv4plRRE3jZzGaeACXHpvmYpz6LVf4chFQq0p1UZx
         2wWzE623wHZCAeMA8GCHT2YxNjecwT200tx50=
X-Forwarded-Encrypted: i=1; AL+hErG6wEm5WCKkoVQtv67qrJch5uW6/TpflMhUH287TMw9CTzwryud1qrlIVB5ZW62UZbUvLBcmH2SkDYDqIp8SUc=@vger.kernel.org
X-Received: by 2002:a17:903:41cd:b0:2ed:1b26:2bf2 with SMTP id d9443c01a7336-2f03ef5a3ebmr435849305ad.3.1796254644886;
        Wed, 02 Dec 2026 15:37:24 -0800 (PST)
X-Received: by 2002:a17:903:41cd:b0:2ed:1b26:2bf2 with SMTP id d9443c01a7336-2f03ef5a3ebmr435849145ad.3.1796254644417;
        Wed, 02 Dec 2026 15:37:24 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f16e685d36sm30145625ad.48.2026.12.02.15.37.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 15:37:23 -0800 (PST)
Message-ID: <55909218-9209-46f7-a7d8-8c988702bd72@broadcom.com>
Date: Wed, 2 Dec 2026 15:37:22 -0800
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
In-Reply-To: <20261202082914.GA2477721@shredder>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/2/26 00:29, Ido Schimmel wrote:
> On Mon, Nov 30, 2026 at 02:26:29PM -0800, Florian Fainelli wrote:
>> This patch series adds support for strict RFC 4861 section 6.3.6 default
>> router selection along with a self test to exercise the newly added
>> sysctl knob.
> 
> FYI, I don't see this in the review queue:
> 
> https://netdev.bots.linux.dev/suie.html?delegate=netdev
> 
> Most likely because the selftest was skipped:
> 
> https://netdev-ctrl.bots.linux.dev/logs/vmksft/net/results/934728/176-ipv6-strict-router-select-sh/stdout
> 
> Reproduce using:
> 
> https://github.com/linux-netdev/nipa/wiki/How-to-run-netdev-selftests-CI-style
> 
> Please resolve this and wait for the AI review before posting v2.

Thank you Ido, is the AI review going to happen if it is not in the 
review queue?
-- 
Florian
