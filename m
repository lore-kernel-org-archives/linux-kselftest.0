Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798134206;
	b=wQCYSNYrHKHNPAcyZAqDmcWDRU9XIXCBFoiIXbbLN7BxsJ0Acum8pJ60xR9iSCLQcqOj
	 0izjOhLwg7fKltyAIDTi2GGmMlw5miINflcMVeKXajivWwxEdb4kIWQuEu8jHQAX1PH0Y
	 S/DdWQKCgiykv28CqA3V0reHQgdFwdg83B2vzmfPLBRPOdoB4W+Gtjc4Ab+6bjCPZGLbl
	 mrB0XqtWlt25utaI6uvdZDR1d0VJCYSx9uM9HmNlk/cxuCdvB0Q5THs7I8yOmJPUi0U9y
	 DLZkzRkoFEOtOof6l1NT450IIGw6aYGru9byt1Tbkk0r+EYbDO2i0s/qS1n5AXXqw1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798134206;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4mmWLz593TtwHjqSqOs1l1QwB03ZrXa4Gv756lt2rEA=;
	b=4mWWjpxIM6xhlcrv8jdF8HA4dDpmoSFo0//1yPsg+xVoupPFgfKUU1AITdjjCAiY57U7
	 uFNBDCpk+nhbL+YU/hYwV9WgWLcrhTMexpgoQZKLqV5EMulFyiHyBxKXovFBClk7eXFn7
	 swL4Q53L6sCNy7/udj6KknAYMJqrEOuRZvJggxKxphCjJfvff1oDbEq8UoANWYfTBvm/Q
	 hNgDXvJYsfz2T82m2dAZke60WT9FgribUWmqG78UiK5clkH/e1O+FLfqexQhHuQzdvpdG
	 CJHWNlPBxC8ibChqYmnP99Wb0zOjDwIgnR5z1eTOkmTh1G5VeHoK941MOcdZZ/dJGQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=potm7evV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fsr09chT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 879E2606A31A
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 17:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 879E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=potm7evV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fsr09chT
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOGQwtq915159
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 17:43:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=4mmWLz593TtwHjqSqOs1l1Qw
	B03ZrXa4Gv756lt2rEA=; b=potm7evVKFitPoML1wjeqsTb3hVG+rxJ8uqubEP/
	yf8mDHCIRWfTcbRTU6q6uePgeZQH5Lqac2LM1PX5aXMvTbkxISeP723JvA6EXS4Y
	OuHFdz2ZAU8jELYF9ZEZ+TuEMk8zbVoGEDP8kkIpYhgNhxdp7EkEEVqHBbVSkdqh
	xu+DjR/TPbD7LtkeXsHBfwi9P79XLkgJXVSKd8SvgMSKtH2iTJsvRKmeYvCGpeZf
	ngbJzVS+pupYZgLI4W+3InsuWfLLbKApGvR5OG6b3fmJvoJWEMjc1s9C/aUX2ezP
	uyjzKaO63U2vULND8fcoGB7Uq9Hx1SjpIKx8/TWQVBZ40Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1rnh67x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 17:43:24 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-953fd87160fso413097585a.3
        for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 09:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798134203; x=1798739003; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4mmWLz593TtwHjqSqOs1l1QwB03ZrXa4Gv756lt2rEA=;
        b=Fsr09chTPHVXsNfkniVqA2nKaOUzx1MdRx/oW69hn0XGZGPSFdlwCbNPHCba9gdxhZ
         tv0DwNDBrZ7PcFi1Q/Pss63xYFYYP+z0M2SaEs7jnpymdqRyPfeO1k1hABzrN9Ldh3V2
         3avvx/45SOqor7Oa+/kH1oRd+20B6Andhcizs59Yrf6H/KvFytLeAy6eGcd7T3cPmGMO
         6Bj9hiLld1t5rzpZq6xWQkIaNSHr4KcgOpH95srQdDkOWSCo1dzS58AcPuFMjajge2WW
         sFqP5myMcmvVFrcZLQf8yLFG9ZTEKY3R1521LIsA7Z1H+kljiLrNScZ+TYsY1opIHs67
         2pvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798134203; x=1798739003;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4mmWLz593TtwHjqSqOs1l1QwB03ZrXa4Gv756lt2rEA=;
        b=q3aN/M/81RxWbrhqsp5Oe/x6mCNAgSLJhE4bQJFEPq320mIC4SjtlLEe2AO3mcoELS
         BtLU+FQnhqdWErCelyNrR8YqZrRQyBxc0TQFvjMtboi18OQwJQGaF/+e7y0MF/tWTGxA
         qJ4i56e92DpdEFMe075Kb88zAd0a57bO2OhsHLsSFlp3qA5vphMRS4xX7UirwZbFOZjk
         xmUK26VmsILCJV3oWwI/QMM6F/qP2eS9l8aR8Ewj7r0yoH8UtmgMuAXop0l1YrJXMrwF
         BT+xFcBUAqtREaf4YSAJnVu19dN6k0aTfUftmkA54We7IAMkhOOsr7hSuAHdGnV+pmuN
         Th7A==
X-Forwarded-Encrypted: i=1; AL+hErHjGKGYGgp9D/oKKcs+AHSwHGwqutsELpenNljfsnbwLwa4UoeEJpX7YqOZtSVl3Y81tcYxq6WaJ/nBtQNsW5Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhn+5bpHMnx9I8f5LKFuGcMQtzvOt2RRaHlVm41gopc1Zrpzi9
	YIQyIlcaHSuRI5DyNykdE7hfE6XogBL00gnOY/m72VVsm9BJkCRRYSfOZflmbyq+Dn11ZaJWMkt
	0EZtoW9EMkvQ4vU+mD6ARLdGZxxJZlvIWuyJqlXtHV9NuKsTzdEMNWbf9abhOJKfm0CMAj6w=
X-Gm-Gg: AZFdTZfL96aui+7RC2p+j06CgWpn5VwO/ToyWUrE17WAkfIg3KcBxA8HiOjL6ypqkn4
	VSVWFZJVQg+o+PwJfLqfdV0Jhg3MOwJTWdy6Oeqe5mC5b/mBiWv+XS/yK02su/higZCnlWaMx/V
	iB2bhiZ5OeBtZjr2RYZ0AwvjJ8zoO6n99ikBRPXIISJwnCCwxFeW59Mw7QIts2pwwDpxPTZmC/i
	9cwnABvudEX3E/xlUfSibzXsWae8cwjJR4opJcmsOUWPV2EeACaTuzGoO2TCdVUAh7l/lKacwG2
	XamuTq+cgdtV1yI0UBGTmZTtAPXTduptmz7d/u8zFQ7llOA/3Rlg/rRinA5utyoVxNz+wQiVGw0
	pcv8keZv8FgcnML4wna5swfx9dcLq1XmMnmumrRKriE5JIptiCo793G2XIYAYZ3ZgxiITQuSjNJ
	3m9DC90XlvqA3+Wc2njIAA
X-Received: by 2002:a05:620a:4509:b0:952:7a18:6111 with SMTP id af79cd13be357-9562bb2d966mr1785818585a.42.1798134203225;
        Thu, 24 Dec 2026 09:43:23 -0800 (PST)
X-Received: by 2002:a05:620a:4509:b0:952:7a18:6111 with SMTP id af79cd13be357-9562bb2d966mr1785812385a.42.1798134202636;
        Thu, 24 Dec 2026 09:43:22 -0800 (PST)
Received: from localhost (77-32-99-124.dyn.eolo.it. [77.32.99.124])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm451787085e9.12.2026.12.24.09.43.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:43:21 -0800 (PST)
Date: Thu, 24 Dec 2026 18:40:41 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: John Morkel <john@morkel.me>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
        Phil Sutter <phil@nwl.cc>, JohnsonRan <johnsonrano@gmail.com>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
        David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
        Shuah Khan <shuah@kernel.org>,
        "netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>,
        "coreteam@netfilter.org" <coreteam@netfilter.org>,
        "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
        "linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH nf-next v4 0/8] Add IPv4 over IPv6 and SIT flowtable SW
 acceleration
Message-ID: <ay1ZGQI2_qd0BVi6@lore-qca>
References: <20261207-flowtable-sw-accel-ip6ip-sit-v4-0-7c5cfc0eb94d@oss.qualcomm.com>
 <20261223160438.24867-1-john@morkel.me>
 <010101a2a3a60889-c8f6fa1e-8d83-450a-a0f8-9b10a1de23c7-000000@us-west-2.amazonses.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="QZaJQ4Q/RfQecnOL"
Content-Disposition: inline
In-Reply-To: <010101a2a3a60889-c8f6fa1e-8d83-450a-a0f8-9b10a1de23c7-000000@us-west-2.amazonses.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA3MCBTYWx0ZWRfX4ZXnIwlH4Z9u
 q8kelolwHdrg+ziEyf9kwQZxtt1/nIXoDJvY9afN6qZx+sMfcATM/emIwDX4SLaS1nRY44GKV9/
 1MYTf3F15Bgpg3/+PYKxMS2HEaFMqyhmTAwRgcBXJTUtdheOCtlxUkhAPMSR6WIPwVPD4JGDyKY
 ONnB9ca0HLf5S6g/sX+RCJQNcjIzaKCE90wyVnenfjdBoQLkFXjWXSB3D3VGL5k7kZ2eGLJllc6
 3JmxpCXC1hpKa1La+gL0NCKH5tSCBUm8zDfVzAzat/+83RpoXmEpA5HBbGTMHodXH27a5E6TTJa
 fnZ2XFOCUpsfIMD92Wr98MRttRp86fKukUVTXrHSTxNiMPlPXhUl3xUl5kG8cKSINxm9Bb2++d+
 5oTbPRodtrRbIb0Oxll1ktNBMt4wSFjyGMDgu7qd9z3XKT3b8wPTPgCBt7GXTiqRtAymCBPH/nT
 BN5ZVJ1pYNEz7NjkK0w==
X-Proofpoint-GUID: fmeyq76Dk0OojcEo7kBlmPTamUxs2ipa
X-Proofpoint-ORIG-GUID: fmeyq76Dk0OojcEo7kBlmPTamUxs2ipa
X-Authority-Analysis: v=2.4 cv=FPiOVOos c=1 sm=1 tr=0 ts=6b2d59bc cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=oN7owVyBLNHHe3W6XE6vpg==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=3HDBlxybAAAA:8 a=NEAV23lmAAAA:8 a=pGLkceISAAAA:8 a=ovVHey4pqetARpND428A:9
 a=CjuIK1q_8ugA:10 a=4VhADEBeMaep48YDcesA:9 a=IoWCM6iH3mJn3m4BftBB:22
 a=laEoCiVfU_Unz3mSdgXN:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA3MCBTYWx0ZWRfX7xdW1FC/f6HJ
 ixOKNvHviBTVO3UaDgjkclueNqlBqoipDJabP6S3lwf+cbPSRZyzZaUh0Cie+A/hBu9z2ifUma5
 u4QYNiMdolkE+0ZuzSwgfuBfH2rogT4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1011 priorityscore=1501 adultscore=0
 lowpriorityscore=0 phishscore=0 suspectscore=0 impostorscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240070

--QZaJQ4Q/RfQecnOL
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Hi Lorenzo,
>=20
> Thanks for working on this. My ISP provides IPv6 only through 6rd, and
> I'm working on tunnel offload for the Airoha AN7581, so I'm keen to see
> SIT support go in. I tested v4 in QEMU (arm64, KASAN and lockdep), as
> posted and rebased onto Pablo's v15 [1]. nft_flowtable.sh passes on v4
> as posted.
>=20
> I ran into two problems.
>=20
> 1) SIT and 4in6 lose data with "flags offload".
>=20
> I tried a 20 MB TCP transfer over each tunnel. With v4 as posted,
> the receiver got no data over SIT and only 2,816 bytes over 4in6.
> Without v4 both transfers completed.
>=20
> JohnsonRan reported the same data loss on 4in6 [2]. With v4, h_dest
> stays zero for both tunnels.
>=20
> Pablo's v15 3/4 fixes this for 4in6. SIT still fails because 7/8
> never fills in h_dest. With 3/4 applied, SIT loses data without the
> flag too.
>=20
> There's another problem when the flag is off. The gc check in 3/4
> takes the address family from the inner packet, but the cached dst
> is the outer route. As JohnsonRan reported [3], 4in6 flows get torn
> down every 30 s. On SIT, KASAN reports an out-of-bounds read in
> nf_flow_dst_check_neigh().
>=20
> I applied JohnsonRan's gc fix [3] and copied the next hop lookup from
> ipip_fill_forward_path() into ipip6_tunnel_fill_forward_path().
> With both changes on top of 3/4, all these tests passed.
>=20
> If 3/4 goes in first, could you include both changes in v5?
>=20
> 2) 7/8 breaks software offload for some sit devices.
>=20
> On nf-next, a flow into a sit device listed in the flowtable is
> offloaded, and the device builds the outer header. 7/8 returns
> -EOPNOTSUPP for "tos inherit", 6rd, 6to4 and ISATAP, so those flows go
> back to the slow path. OpenWrt's firewall lists these devices, so its
> 6rd users would lose offload.
>=20
> Could ipip6_tunnel_fill_forward_path() just end the path on the sit
> device in these cases?
>=20
>         path->type =3D DEV_PATH_ETHERNET;
>         path->dev =3D ctx->dev;
>         ctx->dev =3D NULL;
>         return 0;
>=20
> I tried this on top of the changes in 1) without "flags offload".
> All four were offloaded again and nft_flowtable.sh passed.
>=20
> I can send patches for both issues. I'm happy to test v5 too.
>=20
> I'd also like to add 6rd and 6to4 support to the tunnel path once
> your series is in.
>=20
> Disclaimer: An AI coding assistant wrote and ran the tests and helped
> with drafting this mail, but I reviewed all the output.
>=20
> Thanks
> John

Hi John,

Thanks for testing :)
I rebased this series on top of nf-next main branch where I added Pablo's p=
atch
available at [0]. The code is available at [1]. I tested the codebase runni=
ng
the evironment with veth and namespaces. The system seems stable to me. Can=
 you
please test this series on your setup? Thanks.

Regards,
Lorenzo

[0] https://lore.kernel.org/netfilter-devel/20261217004214.3393410-3-pablo@=
netfilter.org/
[1] https://github.com/LorenzoBianconi/net-next/tree/flowtable-sw-accel-ip6=
ip-sit-devel

>=20
> [1] https://lore.kernel.org/netfilter-devel/20261217004214.3393410-1-pabl=
o@netfilter.org/
> [2] https://lore.kernel.org/netfilter-devel/179751081706.6107.14132563313=
416466562@gmail.com/
> [3] https://lore.kernel.org/netfilter-devel/CAJobxikNqyuP36uH3BbmY_984JTU=
RwxO6S3255q3j_QQ2he-8w@mail.gmail.com/
>=20

--QZaJQ4Q/RfQecnOL
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCay1ZGQAKCRA6cBh0uS2t
rDHjAP9mUNn6MW59Cs6ZhUJzwxCnerbDS0IQrdeHEZ2z2qsOVQEAlu07jUQDbQnk
pN5TLJH3PKmHvSLjk/hDlGzuVoHWnQY=
=Wmpi
-----END PGP SIGNATURE-----

--QZaJQ4Q/RfQecnOL--
