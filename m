Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353385;
	b=34leyNVVh5KTiQhqg3pdhU5Kr2lc63jHu/tyxJ/lasn6ql6qp387Am0Fjm3I0x03L7/b
	 mHCDrGXRYjWmyvvElOy/bJLLoMdbu/QEA7MEqWNVqzC9L4MLl9biWHVBUl4cDov82KVlj
	 1fNHws0iNkPhcPC1jfuI7sC2KKKFkBLB+CHo3JmGXXCXYI/ZWE5bYhqCBgRtCex7Eh9mp
	 N8fVsFmis1lDDFsD5jcTulVUqbWJHnmxVjCT8mx+fIvZYDyDQ+TuHbZ6nwToUr6dW1OQd
	 KvtQixwbK8i95Y7Gvp6NZl4v4KlXmHI3gxbTLyGG5zHuLOGwTUjQTizlmJpKGoio9Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353385;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Received:From:To:cc:Subject:In-reply-to:References:
	 Comments:X-Mailer:MIME-Version:Content-Type:Content-ID:
	 Content-Transfer-Encoding:Date:Message-ID;
	bh=ICGSIuCU32Rkv4KY2D2e1psVgNizYhVfkAHBEoOkEg4=;
	b=QojrEb2X0qP1L+4Hc4jiqZyKdl8Eg617DdyYAzx87w3kBcB+WiSSOUobSorNg6xZWGtU
	 udEBHpPJ/5RhE5xVMpwlvNpX1/jzUhmbglYg58IChiwvr11w+wxjdH7CP35Ek36FMWCYE
	 SitC9khfEK0i3VTiCJLWTVlvUGeddOfmP01F7n3rYTqbE3j43yyv9BkW5p/XprBA11R3x
	 Am15rXVf+SJv0IEgNJ5vtU8E8yWE0egCntGNmD5IqmDryQjLBHHNihkYE2WIjSoDHt10c
	 XDRsYq5X7jigQq4HPeR/QoTwUOaVRxJEmtd2Fm8cBy0fvg5ky0tjm4YdqGM5pi7KhmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jvosburgh.net;
	spf=pass smtp.mailfrom=jvosburgh.net;
	dkim=pass header.d=jvosburgh.net header.i=@jvosburgh.net header.a=rsa-sha256 header.s=fm2 header.b=IvqhXJXj;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=V4nJ6q92;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF84606A32E
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 16:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FF84606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jvosburgh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jvosburgh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jvosburgh.net header.i=@jvosburgh.net header.a=rsa-sha256 header.s=fm2 header.b=IvqhXJXj;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=V4nJ6q92
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 59EB07A00D8
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 11:49:44 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Tue, 15 Dec 2026 11:49:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jvosburgh.net;
	 h=cc:cc:content-id:content-transfer-encoding:content-type
	:content-type:date:date:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to; s=fm2; t=1797353382; x=1797439782; bh=ICGSIuCU32Rkv4KY2D2e1
	psVgNizYhVfkAHBEoOkEg4=; b=IvqhXJXj2xYm/cs9f74tJ+KS7UtX2i+lffQLx
	1Gp/JRTrjqB48ON+oU905wAOu9JGoM+7GTn0bI6Cbh/ekBj2JTi8ixHHQhr1QJDT
	RpfexutwTWHRlJNQZgqzpFvvfH69zJ+WPf1qkWXx6r0JDg2Pg0ZkJrK0pgoyG2Cw
	sd70KGMWI3++79H49E7Bat/KN1VNff3K5Ggm6l8xlqNIeRGBdRo2JPrH4PrFPrSI
	j6uhBzSN0/xClZNQuopJy627WOhfD+jrcc9kGDxomOWE6nZHTXbtmOBvjf3xW0QA
	3Z2eFatun6Ak8oa9Cqsq9m/BIe5zZcyTuWUlSgAKmGFd+PogA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-id
	:content-transfer-encoding:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797353382; x=1797439782; bh=ICGSIuCU32Rkv4KY2D2e1psVgNizYhVfkAH
	BEoOkEg4=; b=V4nJ6q92v/mU9fXsk0VnGoXbUhK7ZOc/y5nWnKAO4ym9AgXOGnL
	uwSDFM5vNtvToYTFqgBx9zfNcTwoE499mhPaETjY9lpDsnLlItB2QSifXBN4kGN2
	VQEYjP3F8lhsMkHyepsui0SLY+k0Di8rS65mBEbBe5jQotSWV5R6yg9OgBoSlcNh
	D1OLLqyM1nTCwGCEDT8qYI3rq1MXL5yXrJhklZv+odiPHPVqN+52d/JAmre3XdDh
	bMzib+P1IkTfXvvgxIgXkKQ7YUnY6iGwJPEaXxKFRkWiV7xrdj0TVD+4vRyVGAZg
	5tyyiyg9IkTsFQfbrHl7CMCgI16ZklkVlWg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jvosburgh.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797353382; d=jvosburgh.net;
	mf=PGp2QGp2b3NidXJnaC5uZXQ+;
	rt=PGxpbnV4LWtzZWxmdGVzdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:dugNg3j2kzEQSeyUlHV1oQ9AqafHvdIS9g5uAoHDCm8f6to
	RaeVr9O2SWHG/c4HJlnK/8agNgWeYbBn15wD+QqJwdvc93EaApXNSKpGiuWVlMVO
	T6Xt+cTLy3RPgdiepVC90VnsLimp3Jd38SiXAcjnUg0R/FYNv/I86LrNlA3qu//M
	eT1lCdYzgM3pfkYlM0Y1ZaTn4vme5e03LcnmtOTmUNp1dv2XBxpmInRIO2U34uSv
	U/UTm2GjvTMAmTAr0E8sse/6Dtk/M0EaFVzyiAFxSYqAGd6xxiWoGYDvtdXEn6cl
	CXE8LWHx3Q/uYgWE3bi6iBhSCK/pDHooysDNqjQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,comments,content-id,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:csEoh6skUlQQonpYyE6GBUP0TKzGFLRuDbCKuqGfEXw=:hvmrMC1h0kD1OtJbf8H/buaY7WSC5m2gxnzdTOrdbms=;
X-ME-Sender: <xms:pm8ha1RAde6hJfFwJwVcZ_mzGhJPU83zABAOqwG8kAATaFi6FSKr_g>
    <xme:pm8ha26tJjC24XvBSjT-4T8BEzLtjwtRZAVqPNU12b1f_IWpENmIdjG8nywO_yFDd
    kY7U6s4lV12Lsp4b4JC7XWll9-brPn0pmeRJstZvG91Y4Ld3S2cAA>
X-ME-Received: <xmr:pm8ha6W5SU-_J5eBP3l8KeuZj3nw_R4gh230Nn_eDS9ZvJvcGHui8OKdTB3GRB_Lie7eYg>
X-ME-Proxy-Cause: dmFkZTFqGSk3y/9cZyoYnlnmWOOcTBbDZH0222qBPyzP/BjhommtcPhCvaVDFCXCbQDpxL
    Z6HBxo0xlfbYZTE4FXl6DLdmUvrnrzf8b1P+fg4OE6tG1fHJjtw2rj7C8iEw9EQcrqdd5x
    21yUP2ZZJiIY5ZgPkYaAjl/0+IgqbAgLU63O1JO+7DgjhLxbhhjZ/RWFxi79XtwSmRhb1f
    9ABKPjRkt4RNBfbe/owVnReAtZmHG8wq8+O/IRr7PE2usXVyZ2xV05fsf99EeA7NH0AzgY
    smP/oduSUMEsEhCWHf3HTHhP1w5wi0CuQb8rHqlFUPXWUT748mR7L86PZiIH6TWjHbxpJ4
    FRgbN3gurdNSLbq3u/xxceGIX5po1xxzVadD7Soj/YXoxeyzM90zZsGHHIET2wzNeVRkWc
    O7hRYgkkwSwtAebY5BmdEt5e0iwHbi+J+Nkhv3pGA3ebxpqwLLi7FmFayTjfbyWk/RM1Ww
    BuctSTvLkEwBZNYW2BrVUXFs683GTwsdQUztHqI3jNUGFolmE/8hmDlotEDW9oYnrtqIh6
    Za3t00A65OBjtp3cYTKretA27Oh3u63tYnC5X6BxVPQ/znzf1gPgNo1xyhz2G2Za7bDL/p
    HHUcmC1P7Cfv8f6egDyb4Prsdu4t+Ntb7rPCSf7G7i22Th/xId5eCCdH5Z3w
X-ME-Proxy: <xmx:pm8ha8_HtIsKB9iAtdy_vAjodnw6ibVCX_t2Rlup5333p64K_QCN0w>
    <xmx:pm8ha6ouQRni7-4OJESKN4WFM3eC0aZev4qgIitWB1MG2H_t6xvuGA>
    <xmx:pm8ha_I50yakMT3EDGruQ095c1PquyxfUy4Tgw7Gzy4NArvmtCTyzw>
    <xmx:pm8ha9MiAS5VKj7IhLzF1swN_zDmAaYdnI7PH7kBzE1oY_gYVvMtnA>
    <xmx:pm8ha5WW9JIoQaDeIoo5dU0BXz9I895_lQ2LtjHVkaG7bPUz8MSIHrab>
Feedback-ID: i53714940:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 11:49:42 -0500 (EST)
Received: by famine.localdomain (Postfix, from userid 1000)
	id D20989FC8C; Tue, 15 Dec 2026 08:49:40 -0800 (PST)
Received: from famine (localhost [127.0.0.1])
	by famine.localdomain (Postfix) with ESMTP id D12409FC6F;
	Tue, 15 Dec 2026 08:49:40 -0800 (PST)
From: Jay Vosburgh <jv@jvosburgh.net>
To: Hangbin Liu <hangbin.liu@linux.dev>
cc: Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
    Willem de Bruijn <willemb@google.com>,
    Paolo Abeni <pabeni@redhat.com>,
    Jonathan Toppins <jon.toppins+linux@gmail.com>,
    Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org,
    linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next 1/3] bonding: use curr_active_slave for ignore
 updelay if available
In-reply-to: <20261215-bond_balance_rr-v1-1-9a19f8aedac3@kylinos.cn>
References: <20261215-bond_balance_rr-v1-0-9a19f8aedac3@kylinos.cn>
 <20261215-bond_balance_rr-v1-1-9a19f8aedac3@kylinos.cn>
Comments: In-reply-to Hangbin Liu <hangbin.liu@linux.dev>
   message dated "Tue, 15 Dec 2026 14:06:39 +0800."
X-Mailer: MH-E 8.6+git; nmh 1.8+dev; Emacs 29.3
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-ID: <1572182.1797353380.1@famine>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 15 Dec 2026 08:49:40 -0800
Message-ID: <1572183.1797353380@famine>

Hangbin Liu <hangbin.liu@linux.dev> wrote:

>From: Hangbin Liu <liuhangbin@kylinos.cn>
>
>Based on bonding.rst, 13.1, when a bonding interface has no active links,
>the driver will immediately reuse the first link that goes up, even if th=
e
>updelay parameter has been specified (the updelay is ignored in this case=
).
>
>For modes like balance-rr, broadcast that doesn't build or relay on
>usable_slaves, the checking in bond_miimon_inspect will be ignored and
>ignore_updelay will always be false.
>
>Fix this by using curr_active_slave for balance-rr and broadcast. The
>modes that relay on usable_slaves keep the same.

	I think it's worth calling out here, and/or as a comment in the
code somewhere, that this is implicitly relying on the fact that
curr_active_slave is maintained for all modes by bond_enslave /
__bond_release_one, even those modes that do not explicitly use it in
their TX logic.

	The broadcast mode itself does not use curr_active_slave, and
balance-rr only uses it for an IGMP special case, so I think that
clearly noting this dependency is valuable as a warning to potential
future optimization that might break this.

	Functionally, I think the patch looks fine.

	-J

>
>Fixes: f8a65ab2f3ff ("bonding: fix link recovery in mode 2 when updelay i=
s nonzero")
>Fixes: 45fc134bcfad ("bonding: do not set usable_slaves for broadcast mod=
e")
>Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
>---
> drivers/net/bonding/bond_main.c | 4 +++-
> 1 file changed, 3 insertions(+), 1 deletion(-)
>
>diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_m=
ain.c
>index e6e7a58179d7..d313126c96af 100644
>--- a/drivers/net/bonding/bond_main.c
>+++ b/drivers/net/bonding/bond_main.c
>@@ -2707,7 +2707,9 @@ static int bond_miimon_inspect(struct bonding *bond=
)
> 	struct list_head *iter;
> 	struct slave *slave;
> =

>-	if (BOND_MODE(bond) =3D=3D BOND_MODE_ACTIVEBACKUP) {
>+	if (BOND_MODE(bond) =3D=3D BOND_MODE_ACTIVEBACKUP ||
>+	    BOND_MODE(bond) =3D=3D BOND_MODE_ROUNDROBIN ||
>+	    BOND_MODE(bond) =3D=3D BOND_MODE_BROADCAST) {
> 		ignore_updelay =3D !rcu_dereference(bond->curr_active_slave);
> 	} else {
> 		struct bond_up_slave *usable_slaves;
>
>-- =

>2.56.0
>

---
	-Jay Vosburgh, jv@jvosburgh.net
