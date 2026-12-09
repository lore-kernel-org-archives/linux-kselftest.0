Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854595;
	b=laK8/0KC8TW+Qt1pVNO4nI369mi2bXE7zMYSEuoIhGfEJWXP+FsKDypHjO10lVXZAhLG
	 afBH3kjqJyjbTzKgdxrVwnBNe1XelaV+S8ToQqPQK5C/RczC+Khc8MTvouxj2tp5+K1AM
	 ASd3nLyQQZWLshNjKavYj4osfjBH9iUgsrxaqBqukU3fCp+nx7J9G7mvhkXCnJXPPVvun
	 dkuzqIcprJQWKkpTZvrfBCzJ18Ea58/l7lidqA960I4fO6L1gHs7izdsSgduSutQpgBkS
	 EabAX8S86+Y/JlZY3ED46ctztnYlqKaRTSMh7iy4knh+etea6oU7tTavFSW9VEC4NhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854595;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Content-Type:Content-Transfer-Encoding:MIME-Version:From:To:
	 Cc:Subject:In-reply-to:References:Date:Message-id:Reply-To;
	bh=HBmsGxEmWLknPbIXM2XtlCYZRHwwl2x3IxpZ50u4Jl8=;
	b=HiH9jAgRu9BZbUfXoRO/wuFi2mO4lhSixSWu6UniBU5sGGM+ouFxyGkoGTO83/uh9Lmr
	 gUmdbxJ5AHB3QgLZpKaFESZGrfgf19UCfifqLRHjPIcN3pJT+qHRU3754tYI66ILpbYpU
	 1iCnHmGZOonkvbvfUUZXLqFWZzx+ckeUyx7+cMuIUtmX56/AT+ysbMPywaG8cxvLP8wzw
	 P2/+0bwmpA6eIRG1UYpPM51boHNYlK+JIEJlvwwdV4IRm9F8tCVggW6KW+PbSXhEo3Gfg
	 YIx62Xg2ESXnsnjJAnoRgbjsvlhZ9fh62sTJzforCGxsH1boTewrnACqTTcfICLHhQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm1 header.b=e9r55KTG;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2WOovKOa;
	arc=none smtp.remote-ip=103.168.172.138
Received: from flow-a3-smtp.messagingengine.com (flow-a3-smtp.messagingengine.com [103.168.172.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B25606A325
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 22:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57B25606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm1 header.b=e9r55KTG;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2WOovKOa
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailflow.phl.internal (Postfix) with ESMTP id 4810C1381B77
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 17:16:34 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Wed, 09 Dec 2026 17:16:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:reply-to:subject:subject:to:to; s=fm1; t=
	1796854594; x=1796861794; bh=HBmsGxEmWLknPbIXM2XtlCYZRHwwl2x3Ixp
	Z50u4Jl8=; b=e9r55KTGIrLtOnkseZS1lF7f4jVg5mECy1z0DYxaFIeV3p83946
	BiP/iJRDfU5y2jINIZACK7x9Ta1dJetLKMTUoIbe5IzR3qme2O4bVmkV6H/t8XrC
	QMjnRLKkpNzelzToPMtaucYRxprd3prj48oVu2ml1U9xj85v5GTsOC90eYWShPKl
	4fc0QHtfa2Ch2gS+F4RfR8k81kWsw+IXvSG2ldEMRma05DwZ2cAMr1eUgTFSqHq3
	8M8u1CkMB3XmwjmM5N7lWbnjVa0gVOBCBK5cnbcImV0zXtrTyHldL5DBW7pqgSdZ
	q08blde9pk2Pn7x7s1WU90cVo5LxAlS4Xlw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796854594; x=
	1796861794; bh=HBmsGxEmWLknPbIXM2XtlCYZRHwwl2x3IxpZ50u4Jl8=; b=2
	WOovKOaHu5NF5vCvIlUv9HAD0hqpLIUHmFepwwDOxnhI63tIm23JBBvbBUrImiSA
	+nSwQdJMcrfivxM3++S+GTEZ85QZMjoc6/YaD2en1iMPflPn2Y7HfM9Ko+pRY45J
	OsCvYgxDMksKqQAmYT96fzOoKzpV4Slsd+c3gUd2nlqQ6omQkNnF6tpOpwV+dM+O
	DiVGTps3Q3zXrN/JK7QPIM6D1IBX1sJ+eENAkGk14gu0Rkv3IFjW3mD/iZVyXQWn
	LJ7tRMQg0TOAXBT07eSD62xgCrXgOnSL+7GGVGZh134MvBVnssZzJXIKRIwwuYaD
	5UEPMIZqCtH+5QfOBxNZA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796854594; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtzZWxmdGVzdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:QuPJa45FquDwL3jRbolyCldU2Hyil4U329H0pvGz31lgr2a
	xA7vqx5s678+B7nGjXv5TBxQlrEVrno1wqrcWOLoGYaX1O7+MizjCtFGuIfSQCrk
	BZ5bDWzV57qiEad3s+xKUI8GRtOmsb2CW7snHsUeqVo6wKnTE9FQxA3N6KpaTled
	qRLru/ZdTr4gXkMqQyjrbYKdw/xn9vfwj8MhwKZTP8lEhBGvc9qIQpg+GfcS0G00
	ROn6HUwtZ3H1lwuGm4QYiaUOzSBPIe5D7FKliaPp0ZnuVb5ojcBW5vIDdCP7Cf69
	mpCyUZT742nmqvIpZeIRJFXgxHT2tDeaEMOdkRw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,reply-to,
	subject,to;
Message-Instance: m=1; h=sha256:gdL6WHUBbGRL0/NBV9r8wS54ojbsPnwjVhxAEYF4BY8=:naHTVnz9Ous1mVO2HQqolfiz+q17EnAJDSBpsSUnXw4=;
X-ME-Sender: <xms:QdMZa7Bb3OXUlDTo3u0JbvyG59SeEvdRdI2JUwpvBPjarqGZf18fcg>
    <xme:QdMZa9P5FQwz_-NMpFM91GqvgKfou78gH30m3v-7-wiB1vNLaRJfwx4xe3xNytLRi
    6WeQsA9izW1NXwgtrTlrCUjvZ9Yzz_qS52KuUXfrZrHiG2O4w>
X-ME-Received: <xmr:QdMZaxRKm8i_xMooAe_CElvsthhkGUFTCkv9E1cctImIFGLfy30-bx82aSby_NUVbRvxxKye9aIKvTQIeEhoNzdt-4OLrBI>
X-ME-Proxy-Cause: dmFkZTF41h24i2BOGdtlOC16N44oz0xKfLkGenUldsHeXmACdP1nAEy7QNpbe7O3XAHbAF
    4IQh/AY6Fh+o2eK+69Jqeej3CZ3t+kI8Gb5D/dCL9nKhPj+Ho2b525qdzdb1mG5o8la+Ua
    NZxlhlfp9CqQt8K3FBYOo4qdLNks98VYpgyNl6OythSdPFSzJjuIMLVnQGaAgXEZ7sC+yS
    0lInofFf5lzBUVzM5z9q9XdHNLt/Aocyg50wUVdN7k9VvUkBJOsAzLf4L/cf6iIGwUHXYK
    bn7QtgPiwmM62xo7GDFNdH8E8ww0QqCE/UO6k2BHKoE+zXO0f1IYL4HKvZxsepXcT1LGlV
    1d6pjR65nvpoelbv6XiXOta8BljoBtJTnWDuEulPvMLzz4AZ4fcNBwHFiyRUB+lGCcW5H/
    ALNIhDSsaYYkh+01Tk/1hxgv+fU9KlLegJ2A8/EGis8nFBbsCPqcHATevq2ETAGfi50Z9F
    dBzA+zkI0wkiiFZA9Mw88NI6w70aMPRmeFrbMe65t8qVmEBfs/K/SgBiSOSSRg8uhid5ni
    EMmJn81z18gbT4Nn0eaYgSLSAX5Rr/3pr5676xnOFPuH5xyFLp6ai6AE4Cn/T/cQ15ozdT
    x0BbtjBTJE3S2b0JeGtRrIPXffxrJD8GR4dMjHr10k98KYjVWPflBxXvsODA
X-ME-Proxy: <xmx:QdMZa-vJRl87jDJY6VJYa2BYRetHWNowJ-KMVdweTv4yJUfHaNKfoQ>
    <xmx:QdMZa_Va7mGGLcZDK_53F21zlTTnpY5CDfwqcUyiWJUQPJoTMOtyBQ>
    <xmx:QdMZaynp7Jk9zdReHjc-1SOByYaYXZ_-D5fLAD6vZyqOn4MS6ehXRQ>
    <xmx:QdMZayBv7rGkK0I7Izweop1KM6pd8rpdnUews5XTi3j9i4bFmvPXsQ>
    <xmx:QtMZa6GrJyqSoyQJQi0rh8ij4ZoRKYVviUbEjjKfM9N_EnshcXo5UmgO>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 17:16:27 -0500 (EST)
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: NeilBrown <neilb@ownmail.net>
To: "Herbert Xu" <herbert@gondor.apana.org.au>
Cc: mt4022@columbia.edu, "Alexei Starovoitov" <ast@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Mykyta Yatsenko" <yatsenko@meta.com>,
 "Andrew Morton" <akpm@linux-foundation.org>, "Shuah Khan" <shuah@kernel.org>,
 "Thomas Graf" <tgraf@suug.ch>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>,
 "Ihor Solodrai" <ihor.solodrai@linux.dev>, bpf@vger.kernel.org,
 linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, tz2294@columbia.edu,
 "David S. Miller" <davem@davemloft.net>
Subject: Re: [PATCH bpf v2 2/4] rhashtable: Don't retry trylock_irqsoff
 lookups with IRQs disabled
In-reply-to: <axka6jsj0el_pMLF@gondor.apana.org.au>
References: <20261122-bpf-rhtab-irqs-disabled-v2-0-207aedcc2215@columbia.edu>
  <20261122-bpf-rhtab-irqs-disabled-v2-2-207aedcc2215@columbia.edu>
  <axjtnx02H2-ZAZ_6@gondor.apana.org.au>
  <axkYSTrGDgppjQvU@gondor.apana.org.au>
  <axka6jsj0el_pMLF@gondor.apana.org.au>
Date: Thu, 10 Dec 2026 09:16:24 +1100
Message-id: <179685458474.34864.12946282341720380272@noble.neil.brown.name>
Reply-To: NeilBrown <neil@brown.name>

On Wed, 09 Dec 2026, Herbert Xu wrote:
> On Wed, Dec 09, 2026 at 04:58:49PM +0800, Herbert Xu wrote:
> >
> > Question for Neil:
> >=20
> > Did this stuff actually end up getting used in the kernel? IOW do
> > we have a concrete rhashtable user that moves entries from one table
> > to another without going through an RCU grace period?
>=20
> https://lore.kernel.org/all/874lh0t1ls.fsf@notabene.neil.brown.name/

Well that is interesting....
Partly because
Commit: 82208d0d54ab ("rhashtable: detect when object movement between tables=
 might have invalidated a lookup")

says that the rhashtables functionality doesn't support
SLAB_TYPESAFE_BY_RCU functionality.


>=20
> So it looks like it was initially planned for lustre.  Well lustre
> still isn't in mainline.  So unless we have an actual user of this
> feature, I'd like to remove it.
>=20
> Any objections?

No objections.  Checking for actual users would need a bit of care but
probably isn't too hard.

Thanks,
NeilBrown


>=20
> Thanks,
> --=20
> Email: Herbert Xu <herbert@gondor.apana.org.au>
> Home Page: http://gondor.apana.org.au/~herbert/
> PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
>=20

