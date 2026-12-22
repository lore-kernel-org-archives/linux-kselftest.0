Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.73.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945061;
	b=sgfo3ok+TgD+pP2HhSPmOllAkiI4hLvyd8Yn9K76GtesjmdG9+S1AGEyB0A7S9he3HbN
	 osxtDslGzxVjgJfFKlFiQooWuYHjAVVupbQEu7p8tc6OX+8pj7v5TQMrjaL3x8F2cmxHN
	 yS8nQOllIw4MJob1VfZ5cJJQP/TsyF3sxMqkXpJ6SOETxuW43oiFWzUauT1yMmTCyxmz/
	 zLUKSfrBbDPTLJA219Nfl1PrRsUonGJgcCjbipe9m03tb/Z3fwQG9LHSNa4Vtt6ODUsnw
	 Kir0VJFbAl4V/GFG5zs63QARUjTVPz+yhAU8/s7Lo0XkfjAcst7vVJf5tFM6TAUYRfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945061;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Content-Type:Mime-Version:Subject:
	 From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Info-Out:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=nZDBCJoSTqKP700sPdzhCZ3s0vurWgIiVhtdpgsqcYY=;
	b=nTDIqsHJ8DeNVib3Ore80bbAPyJVBxjQTd36h3ttjDcd3qt4SbolTImebhAM4pa71qN7
	 GJ9t5lCWrO6SEmLUxRD1s6gxGB4hMiaVUzYA0BUSiux0WXOtU9xJ/dTUL1SL4aaJnMQbO
	 SiSnhagclnxm0GyD2sJmCpO+ItFtZt9+BybdvYCcjCCw8nCwJm6G+MoxAIWtrFu5BYDHp
	 efaWq9pvGahpKKHxDrUveW/ZBSoz4I4Nz7yH/L8t9EQwPhgwvgmD27ttc0mPF0YhlLPv1
	 B84h0zvNoOwPKFOZMv8EF7ap6GRl4QznhWrmJ1rj3ALJxhCF1Xp7E2jK/ZuQNiQ8nmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=verdict.gg;
	spf=pass smtp.mailfrom=verdict.gg;
	dkim=pass header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=PXrbZ3ID;
	arc=none smtp.remote-ip=57.103.73.251
Received: from outbound.ms.icloud.com (ms-2001l-snip4-11.eps.apple.com [57.103.73.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB31606A333
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 13:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CB31606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=verdict.gg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=verdict.gg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=PXrbZ3ID
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-3a-60-percent-11 (Postfix) with ESMTPS id 17F0A180038B;
	Tue, 22 Dec 2026 13:10:57 +0000 (UTC)
X-ICL-RepId: 01a29de0-6215-7a6d-af3d-4d7bbe62e163
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verdict.gg; s=sig1; t=1797945060; x=1829481060; bh=nZDBCJoSTqKP700sPdzhCZ3s0vurWgIiVhtdpgsqcYY=; h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme; b=PXrbZ3ID1Ld0oD13GXTFBEx7RBrDQtZ9o+31ltWHMMjHBS+6PnJEbe/qVG/vyexDCVuBKhxHlVKrmZ4ysj0/WcT64Z3dV+g6bqRcIw5sGXlA+LDp9sEXMse9VQDnKXZ0R2cdPa6AKscwpmPw2TG/eqnACq6hArjLJ9yjkUrDaTHRLxscDKuRX5gbvLcNqVOBVoGd0F6ni9xQeygYKmPSoy+uhQH3gu3FsUQmKwBoka5vpARjYZpLm8LC3SEOh52ptQGC9LKOVmGy1oUgXUvYYtGZj/RsTeElOgSISr4MUfYbJ00GBqA3KCNtg0wcUZg/OxFOEokJiaPAZSu/p8kjCQ==
mail-alias-created-date: 1621344842221
Received: from smtpclient.apple (unknown [17.156.208.39])
	by p00-icloudmta-asmtp-us-west-3a-60-percent-11 (Postfix) with ESMTPSA id D4BFB18005D0;
	Tue, 22 Dec 2026 13:10:54 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH net-next v7 2/2] selftests: net: pmtu: Add IPv6 multipath
 tests
From: Vladimir Vdovin <deliran@verdict.gg>
In-Reply-To: <179751103801.3147.8199434941576765134@kernel.org>
Date: Tue, 22 Dec 2026 16:10:42 +0300
Cc: dsahern@kernel.org,
 idosch@nvidia.com,
 davem@davemloft.net,
 edumazet@kernel.org,
 kuba@kernel.org,
 pabeni@redhat.com,
 willemb@google.com,
 horms@kernel.org,
 shuah@kernel.org,
 netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <A6B1DAD0-29BB-4B71-9195-96E592B1086F@verdict.gg>
References: <20261214093428.38906-3-deliran@verdict.gg>
 <179751103801.3147.8199434941576765134@kernel.org>
To: netdev-bot+sashiko@kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Proofpoint-ORIG-GUID: jlZhIiuAbr8T61-qJNvtXoXxmzfolHaW
X-Proofpoint-GUID: jlZhIiuAbr8T61-qJNvtXoXxmzfolHaW
X-Authority-Info-Out: v=2.4 cv=f7bdl+yM c=1 sm=1 tr=0 ts=6b2a76e3
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=c8vfPlyRl1mTKFn8zNL0:22 a=bDOeu6LTRK7_zQhwhcr3:22
 a=TrgyxwWyqKqGpBpWX_cA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNiBTYWx0ZWRfXzUWxYhQlosR4
 bimYyC+VReiD9QrBF1Y/PSQJ3GoP6TSe6ogIkmzqy8yORp9d9QKPoSrZqf7rdtJ2MYGU5ZN5agi
 rknFZWcQsstv7FSNBQ0TJiaQ0r97Jho=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNiBTYWx0ZWRfX31l+9vh3D7Zy
 wU0sK5ZtBhEOECS+mEqQIpJhKKghep11IcwzUnGD5PqQVu0G8tA79q98dRhfhHdDpmDGNz1edNx
 pT9kv6Dpebn0M1SKnC2kqko9rui0j4qeK40BIkY5bCvBIivMD6cRhQzTG/3Pgb62XGcmurRvxTU
 R560bXQ4yQEflfC/yUYKXM5gIrislJ5NvowZ+I0FY430Q3vlJTb5OCtcBMtLObTkS+KS1x2lC+C
 Qw7WWvQv1OaGU8NT5zxlwe+o5n//kb4Jj4x5CwmxogawD9hNHQqCiXL9Cbv48VaYxgw5lrVR3nD
 fSEgTGWFiqXwsABsuimSrm6GMU9EEOCozNW5pFx7SycZ5a0j8r5PvmE76p3N/c=
X-JNJ: AAAAAAAB03cAuRJwzO9PBR7DB3wgmtH5yGq8J/bP47me/aINjHqZCFP/Kqf6Q9+miYeAWj
 UIPcH68oq+Km9WbrJd7JPttDZT/9WuJoUFiSlP3s1C0X3GA835C3VbD9y67WKedhGGTlH3
 jwKHbCfufAQ1aEBBHUv1W6byPaMLMz768uefrL5Js7bQp4Z4ziYI2NAiRoMSduSPrZErO5
 o1gG60pujuiekSjAd+9GT2ie52PHysxLwr4zl9v6sxsciUg/i/BYfWPwT8KJ7+YpvHzMMq
 a8+lMmmPUYy3S3S4MUq6dPpQ829GICfnF+Csxf8JTw8jGkR6W8OvbkOxqmN+oNuVbo2Aa5
 MvEXzApcXZhdmU61ZO9tx21W7It+2pOk6puVUKULuPQyL5bc9v1Y7kjqG9RRBthngetH3I
 RjmMgk+zt3bkuQvG8tEaZylfG3rabvBGJ+FNvX77Av2l0Scial30yw+igOilHEyYTMiECs
 0ofbIy7z+fDfppfv706S3Xkxd+Iml7KZAU8YkN9iQBR0n12x+vXK9F2ynrAGmnPr6jYIFx
 n+q8kGaB8HaEtHTiUBy0nCPy6cZZ2c0K9AvrXPiE1HukBJ3jTseumK/99gI8+IMpYqMz7j
 UDvAWmVV4Ksypc6AfRTHAMVfm5vDIkpP8YkkjsSvqEz54LyZX+0XZMPyqxB1UxSTuR4SeZ
 Q3SVwOFLltgwRWfxS92HBKGGmM53HVVEXAM4t7LyDcOASlOi20FPTzkB2a+LTxEb6GLoKs
 GV4QjOt6v0xflkzTdhjx8C/pJHPJuBMBG3B327Gd4+4mUEI3LVURyxE3lWmP5ITFRrzIJI
 j19VZeZxSk8T6tHesNXAKe6AdQ0JvRV73Oq5goxteJw70ep/UMzpW7lvJS/a4lFf7N5Hjg
 ljZ8dO4sLSWE43r1eW5SUekdqa3bHf5ObiFSkXLFBZECBqhFbuSx6oM1mgDW3wAl9ZPvTa
 7UASs0r+m9xu7khIW5Ce0NR5JvXSRNNREqvNyUpMPsp1pVMZc/chBkHwIBPr+XckvJ4Cuc
 I9kSB1VnZfb1KrltFRBJM2EyQH8crlPJqyUIsYTpbUp8SLoJgNPC0w4BTcQHz04lOnHac2
 HFkRVaoqmN2mmqFJKcPRN+qu0ewElDuBiHg80yDg+o39lqktBxwUKrWG0kKQpEOUmP9nIX
 CRrbKeVcw/aduk/MtPIb7nWGHO3VQLezOB2d7LAaR4CCBcWrOX/KRd8qB68J0C2Ffu3nu/
 JIiPhgs+rqSdM4WJKEuiEcRa+6USN9MoZFD7Fn2xd5wOHd0nU9nczSIz/UMZintnoC/Dm/
 0xsHPJ9shCBSNB/E7umtZAU+///K0WVldZ0gdMujINaqN76Ryo1nbTsUGcrczlD7Se+Mgr
 CygEx5wItcEV+FlfocC8QD7dzRFYITOqKCbdMntQEkBmXWssn2z3N39ekN6goc1JAMTssR
 ajKCAy


> 
> [Severity: Medium]
> Does this make sure the IPv6 tests really use an ICMP datagram socket?

No. A failed sysctl write already makes the test skip. If the write
succeeds, ping can still fall back to a raw socket.

For v8, I'll run the IPv6 pings without CAP_NET_RAW and skip the test
if a probe to ::1 fails. I tried this locally and confirmed with
strace that all six test pings used ICMPv6 datagram sockets. All four
IPv6 cases failed without the kernel fix and passed with it.

