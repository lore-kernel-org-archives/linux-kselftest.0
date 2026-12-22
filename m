Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.72.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944978;
	b=e3AwJnTxjA8zMu9YwwCOek4kSpTdR3E+oJr62H85djmQBJkSPDi+iP0QAScwa3vOmGqs
	 XKjOcqwJM2CcxXdzUmdX9zJ/BBTwPC0vskQ7ZzSOZ7KDL61V41AXsYcDbbPQACLdzbsKj
	 qFKcWLrRIuOU+PNHZZT8rsmSIzBau63S53RoJP16O/WRgLzh/aKV0HtHr9Gajemh++2ec
	 XzHav1GWo7SnP7SD1Ccga4d7lvp7doVdgPH24AVhmPiIEcF4SO7LK1UWznVaBAXru/79x
	 ssz6u1QHajFMpVi3HZLMOEeUhkFEzxuD1+oJPZ9bO711GtuCcdfq5n4ylsuuNVgXg3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944978;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Content-Type:Mime-Version:Subject:
	 From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Info-Out:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-JNJ;
	bh=Kctef3ji1scd50vcecQdT3qLcApOclStMlQHCuyA9co=;
	b=UftAXe+jfhGlPEFp2JA4WbjuIkjULt+1ziH2uwMvlo0x7sjhy+dRkTsSGWtahqpreDiA
	 yWtSbswfQVwuAoqmIkXjx8eX67owANPqpU4mU6+af/nYn/9votVvvq3XI/MWt2cOEY5O6
	 xQ2nDpoRrc/LWxtyGJOAstaMZvgXDX1D6u1MzuCowFf/5Y+j9qF4uRjN4gbD7PXS7iM5b
	 +3I6bJ2BglF2/DnZzYrqI6vIyKLdxB77SfkaxezXWCWs36l4hDO79nInx55Pgyi4DP4p6
	 XSeHReSdgts9ncz/zYys2+ugCGSl2K5EeGX8DHqCjB+YlP1jUoGOJQn6RZDjrPFJLGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=verdict.gg;
	spf=pass smtp.mailfrom=verdict.gg;
	dkim=pass header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=XDE+S3ur;
	arc=none smtp.remote-ip=57.103.72.221
Received: from outbound.ms.icloud.com (ms-2003k-snip4-11.eps.apple.com [57.103.72.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58692606A31A
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 13:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58692606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=verdict.gg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=verdict.gg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=XDE+S3ur
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-3a-100-percent-0 (Postfix) with ESMTPS id 9267F1800133;
	Tue, 22 Dec 2026 13:09:28 +0000 (UTC)
X-ICL-RepId: 01a29ddf-0473-7b6b-be1a-e36484b29870
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verdict.gg; s=sig1; t=1797944971; x=1829480971; bh=Kctef3ji1scd50vcecQdT3qLcApOclStMlQHCuyA9co=; h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme; b=XDE+S3urUB9S9SvPLDzVk/zR1WQV4WTRr9+JbfpStFtMk/LavZhiWRutKRCLoDccKFeRfQ8ep/MYPG00qOdyNazQYEyYNztKhDiSjtqew2rFI05gQkTtxo96pqt9t/y/NvXxIJgAoCY/rmZm52QuX+4Vwqt7PBr7XEwu4hcaKKdZQaTxzZENpTePAmzp0XwIMnl1/W/1ZqiBoiSPROheljL6+l1ojaiGTDsGeFC/F0zaBQXTw0a09O0bY6X6KY+JsuiShDi6ymv8pJMsNoE4xjKcbo83gzcTBQL7GkreZ1SmJ2C2tXWtYmQAZliXgRtOgeF4oyb7Of1GWc+i/OGn9A==
mail-alias-created-date: 1621344842221
Received: from smtpclient.apple (unknown [17.156.208.39])
	by p00-icloudmta-asmtp-us-west-3a-100-percent-0 (Postfix) with ESMTPSA id 4C6BE180011D;
	Tue, 22 Dec 2026 13:09:25 +0000 (UTC)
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
Subject: Re: [PATCH net-next v7 1/2] ipv6: Cache pmtu for all paths of a
 multipath route
From: Vladimir Vdovin <deliran@verdict.gg>
In-Reply-To: <179751103680.3147.11531654664156355952@kernel.org>
Date: Tue, 22 Dec 2026 16:09:12 +0300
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
Message-Id: <C97E04E1-65A9-4F56-97EB-128957C86F43@verdict.gg>
References: <20261214093428.38906-2-deliran@verdict.gg>
 <179751103680.3147.11531654664156355952@kernel.org>
To: netdev-bot+sashiko@kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNiBTYWx0ZWRfX0XEHNqbVfdTK
 OsZkGboSPt2Yk57bCpcATjmKae008nGPgVjdFNEblYg3doF66ml2WNUf2pW8COPKOw9CRjgi9Fp
 bB7Hx8tkj77nYuvVP3r9rRATLsX9NCV3uQyUvST5l9HYbRAiOIwsCqUm9XL0u5wfgLI3riAcIZW
 cW1GLepSd+Xfu8Y37RhlSBFnIfyfuFzVviMU3EGgH2v5upQu9iQq7N/VydBqLsF0/JB7Q1KWniv
 HZFkJ3oh6ccEZSInmfo1Ihh2VorjTgM90M4kw0fN8sI3r3YQv9l5I9/CknlPnXZ+dmfmZ84wuoD
 hSwmqG2I6PhQmGrAzGa/3MY8Sd/aul4G+cJn8WQxlpaZI4+SZv7cDiahM2YJnw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNiBTYWx0ZWRfX36Ks/wYY9qw3
 VRfe3p8SDFkICAWHVr4s7QXBfzsEoMJ25aX618S21HG3TuFBM3gB67TtqBjNA09TXoUHzyKSPoF
 bCW7p4iODjR+r42rCZUIBVnzIyqS6HA=
X-Authority-Info-Out: v=2.4 cv=Ca+dd7rl c=1 sm=1 tr=0 ts=6b2a7689
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=HxOO8S7qDNDRVQTpMkN7:22 a=Da-wPGOzCPo0rgK0bsWi:22
 a=VwQbUJbxAAAA:8 a=QxPimxlYwK4UPFOAEbUA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: tT1vs5JN1n5pvXMfRyK0z7rzp6Yor8se
X-Proofpoint-ORIG-GUID: tT1vs5JN1n5pvXMfRyK0z7rzp6Yor8se
X-JNJ: AAAAAAAByW7IRm9K2MXjPlmFfMP3M9bcvR4vKEC5Du2LIG/K/+UDM6cHnqaZnWSxz0I/Fn
 yHq2e0cqu0V/U3vlTMEpbhPhfkngadrpGb7n7Oez+sn7Uy9bHvVr66bXHLXla/PQ9uggqj
 yOPLEl+ALBdaFckjH+Gu69XrgLYhK5MLhx0RwVNUrciCg290/9PQNwsSsBaG6D5sq4lqIv
 wYDp/ukvEya1Q/MQme60LfSqZDTmAoC7pHDIE+rCWQrSF8T7czPqp+rvQUhujswB5gjuYN
 NQiEI7zScnipxUtjQa/S1yWInfTGZMkhmSd84xk8KxSAqbkYdyE5yFCx2zWvAN15qnZPRg
 O0JzNIDDIe7CStxGUFi8HhrVNBQPI5BSzJ3m5GdOgCnG4Fcd1zHW6RXPVOD38uvWTo1qB7
 clJGM22w9gCuJGRgyj/9ik5WA9w/WTE75zInBfizJtPpm07qP9fj6iwS8EAzxEOSFr3u8u
 fLAQY/74vcuC7AX/m/1w0re1cgvmsPWukVU7RUQYKN+Zq/P8YlJ81FPrbNQa6n72hpZRR5
 rU2DEy+9qgP2EevvSN3qfREfsjX1zvtimOUZsHv3NbzfoWf+jNzPmgWRBgdvZuCg0DAQY5
 Qbiy7msitJFo4+i73ZAUQXInbEIOrsbTJHzouaiE8D8JTnfSNatFK+VeSdEATgt7rmlXvR
 +rfciJl7puMXDjLzECj1jslj1Bli01QiI71YAkhvQyXDUhvSCyUWvODNUjyw/NJ3Brox+W
 sHAXETF3yVleuHupgjnNOd7fd4tRx50eGIvXOaHiTleoqrvwxf8i2BYPsAFQz83s4iK2N+
 lGbWcHi/lcUsp0HvT6+dCMYn4rC0t5UIwbeNOakv5ovN4IGFRnkxptaxr4DKHMe61Nik6d
 jzsr6mdkF5M7Gw1pP5eFn4c/f9UY2nV6dbZ0mjHucGAEKFHRPgrm5exN0eBqC3jvd+zPUd
 hDmS9qyHj7JAA+03N8onh+MdU3K7ldEoU3rfMwPTLx3ixsV17vB/Baw5y/7E2AMuycQLIq
 JwKQAJkrSl/KN8N7W4EQWEAYXQ8EtA2ZrV3lA9rV0eSwn2G0VsJFnGuTqoRNAcnMwdeBrV
 20srbZZQhZ9wpSsNBKySynJWMWXTVXzakGaKV6IeTfE1nSqjH3Z8NGgJ1uoMTbUOjQMoUl
 G/VvQKMMVYeGPrV+FeVEAbpYRg3JYMITErB4ySDClyy30PeILfAfpMg9WA4HnU9LoJSJjO
 QO7vQwt8vWp/105n01WWRYiL8lPY6v2tS88mpASl2+JL2Q0zgadbMTvIdmzNNuOGzZOgv0
 Tk3y6GXKqiuy/GKYYqlQte0knt8/LmMCwzwqClHWZGGY106RNLeMkfd+tfvSpmPpUzPUa8
 0BFnLv0EnjrbUmrxc+cy/nOGMlzkzfAz4Ftew4AksLogmWcicgpWS6NEtjjEn1zYi2JTFA
 KCgOCReJWEC4NbsEDdAADH


> 
> [Severity: Medium]
> Can this unlocked check-then-write race with a device MTU decrease?
> 
Yes. The update on the selected dst already has this race, and the
patch extends it to exceptions on the other paths. I'd keep the
existing locking for this series, as discussed with Ido on v5.

https://lore.kernel.org/netdev/20261208085327.GB858879@shredder/

> [Severity: High]
> Can this callback be handed a nexthop that is not an IPv6 gateway
> nexthop at all?
> 
Yes. The last IPv6 route can be unlinked after the PMTU walk checks
fib6_node, so the iterator can see a replacement. In my local tree the
callback checks the address family and the FDB and blackhole flags on
the nh_info it receives. An IPv6 routing nexthop without a gateway is
still valid here.

> [Severity: Medium]
> Is the removal of the else here intended? It changes the behaviour for
> RTF_CACHE dsts.
> 
Yes. A PTB can resolve to a cached dst while another path still needs
the update. Skipping the walk for every cached dst would miss that path.

You're right about the gatewayless FLOWI_FLAG_KNOWN_NH clone.
ip6_rt_cache_alloc() saves the lookup destination in rt6i_dst.addr.
For v8, I'll check that address after updating the cached dst itself.
If it differs from the packet or socket destination, I'll skip the
nexthop walk.
