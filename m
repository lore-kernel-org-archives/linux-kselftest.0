Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619824;
	b=JADVw8p+Ph43JUP5YkVxqIUulo5w4F0Z7E0bqeNMIuMWgVcBpaoCOeuJJrdqjNoCgWSZ
	 jFXThJ3DhBvE+gq/dmcRoIn5bYkxS58yvVv7f0zL9h15PHOFWjqNa2bYIKlnZqLGm+3Ka
	 Kwfad2MqJ5+Zuz9XigTvh5T+wysgCn0/AZ6bfIWh6/AX95p+/0+b0wxHl29v6LzMtnQWp
	 ecpEmsfeIaMEOLqe/Gkio+kuQl7e+3Zg6cpr58aNSvYusgQ3PgRoe7AChmBxUXA9Z+O/0
	 Yh3O3np2LZZ/1mRhTVBe1YG01gLvz31i9BXrcjDz17Nt3mHFhQEzlEaoy7TYDSOXHdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hcuXYVV29PyT/82Aad0GCpdqnAwSi7GxO/q7WqFyhxw=;
	b=iLoiEV5GxhvKsIdGIMZ5gKLvwitbSk56KWZCrD6TfQdUu/oWB8P2+NMJ9uhhBvreRlym
	 qd2IDKb5h49BuEWWYtkdelAnLGOQ9kzbAYthKGjUeiIXb1okhXgtTQSSnFaHs3U+HjZLq
	 CxA4JfI5PjeHN1LTzfsMGy4yFA9J2RDCS0GTDX96MkHMh1ALJaTE01VMMz32vb2QCKmVE
	 EkYytW9nV3T/nFGHDVfiuS39Tp4FDzkx+wEFaCnxwgf2M4miFBg2yk1ZvmvBPAEEgRop1
	 YAuv6djDPAgTUiUtBPx16Z7Fb17Fj72BXsYRyRrjdvU6rSdOngVAeRv5/40Crdcopqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MEk7tM9p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jJY82CBb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E79C606A685
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 08:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E79C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MEk7tM9p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jJY82CBb
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU7kYmC2219163
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 08:37:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=hcuXYVV29PyT/82Aad0GCpdq
	nAwSi7GxO/q7WqFyhxw=; b=MEk7tM9p/h7Py+KW921w9ezkt/Hs16c1mHHvS64m
	zy9eS6GlINABoOnh/eU6pvKgMkkhS98mnyaOnfxxQQYu9L0PweBxI6xYNfiQt5pn
	ueHiXvoyS+qUm4FWSmY29Ux8WfNoM+c5yIMvgJpabXtAmdnJfnS6X1CyzZnY/bx0
	mG/pCBfz6PLxvb76JiEfTDt//bEvgbPQt7dnlHIdrCyNyraiyhUDqqEJpaExdYLv
	fR44REE5+Xk2NfDbzo679XBcisXv5TwSPfcF2edDFG54ibjDqwLGtWat31ZYzf6E
	hpOqOdcjJdWkXzq/d0PNJ9ksSgHlufxFP1aBzNHD/Ism1Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5g4v3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 08:37:02 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f37c94ceeso1117278285a.1
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 00:37:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798619820; x=1799224620; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hcuXYVV29PyT/82Aad0GCpdqnAwSi7GxO/q7WqFyhxw=;
        b=jJY82CBb2yrS/nh3VjnlzElTKRvvIcrDH6KY29FSTo29ovjMgQ624X4KvIvpbHKDzE
         0hHvXW0nVfetQDRX0uXVHi2CwYnABXoNpohFopYIcW8/5djCuQht1iOj3YYda45hvzSN
         2jsSjvLFI+haK6VD03gPlG/QW08dk8j9H+CKak2KfZjFwar/TYfGEbhFJxZaPZn9OoQl
         1McGuifhA8uZzAZHxSgL+D5SvFveFPnR1GJgt6WbtuN/ChsqPJbJA5nnrAm6A4eBTGP9
         SRfN5TA+uubkBLxPC9HPCQlDTg6ci6VbD6xFjMFVTio+GUgk1AwYTDI66dxow2dsBawx
         8Kmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619820; x=1799224620;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hcuXYVV29PyT/82Aad0GCpdqnAwSi7GxO/q7WqFyhxw=;
        b=D2Viw3U9G3TAkWh//P1iraIIY/iqBpFKxfwxoWJ69S6PkLN2Isnc2NxtLF/gGEgG9G
         ijMZZN3iSPIeQ4cvbWpdCj5HK6eTMSyQunGWcg7gxGKNsPafUqwzawIz9YA5eaydZJ8j
         Wi9N+am1sqbXGdOPhPggUPiW596tJHCq0J+uSsR4b2bFtQaRPdY+NGpHullJMGhIdCcL
         MReZTFh0eDgVn8iu6Z4nxpA0QliFZ+ySBEkBZUgWQt9Av4HBz52BB3+0/JG3D6asapsa
         Ld1Va5ESsDEDtM3bVe4CDMVke54770RaBxJNcldCYifj3iLVV0Es/xdBOhZtRIQgjbiM
         iNog==
X-Forwarded-Encrypted: i=1; AL+hErFT/oZKgeFXDw6fCVjAg6VSOEKlkQ927gDY8aoEny2actI5mFxFmhyfABxsnAL4PkAKcHS/8OLM1mnqfzY25Cc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUaaHuqMvAL8mtZD8D7oew37vqEJlVq0LmCcD+NWEcaxCU4Iza
	opzirX5eJaOf0PT/VGnEPFaFHD4aGiS9VBaXFDXrkZVvubFBGHP27kyfXiu+DMrzOy0Kfxb3Qay
	HLB/6yhYiCIXw7ipyrYTlaultQb6UZgvGqaIJHCccQcowbdgLXLUsy1wHNKEQ+ndLeeedg+k=
X-Gm-Gg: AZFdTZeWi1jzbQbzmBUTC8njHyXgDFwvwL8O6zODGFQv08cSe/x1voXFyQIckPw64Z3
	4gHhgPT/LYtdT/nf7XGOhllcyCDTYiaYaBQVuSpGozYc1cVMzNPqt/OUicHtZi8dOhpuKjYywIz
	jVYRfexcrNTsjBrxv30UUSjU9lRopSeDJs414QER477ela5Qg1in3CZmSUobPEoo6/nF7ROhmsR
	MgugAkU5A1bHi92zFP3fs2g+1UQ0Nxfegc0qO7kJzgsTH3aE7IOfq4SSO0z1ndN9scF/DI6WKDE
	VpRK4MMziVJlD1vSwORYDCfjPGPKPGshboKZPXHu0xxIdE87v5uYeMnFXjGIfZzK88KtqHVj1Js
	82PR0+gz/DQ4ZCNF9W4xAERdgU/BHQ1RHDbDkpT91C0wukbGiWcFTYkibbE6ePdNYkctwlg==
X-Received: by 2002:a05:620a:c4b:b0:94e:2239:f136 with SMTP id af79cd13be357-955a1c827a3mr4593435085a.17.1798619820284;
        Wed, 30 Dec 2026 00:37:00 -0800 (PST)
X-Received: by 2002:a05:620a:c4b:b0:94e:2239:f136 with SMTP id af79cd13be357-955a1c827a3mr4593430685a.17.1798619819645;
        Wed, 30 Dec 2026 00:36:59 -0800 (PST)
Received: from localhost ([5.30.7.13])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm862265665e9.7.2026.12.30.00.36.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:36:57 -0800 (PST)
Date: Wed, 30 Dec 2026 09:36:56 +0100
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
Message-ID: <azTCqNvWzBTTdESu@lore-qca>
References: <20261207-flowtable-sw-accel-ip6ip-sit-v4-0-7c5cfc0eb94d@oss.qualcomm.com>
 <010101a2a3a60889-c8f6fa1e-8d83-450a-a0f8-9b10a1de23c7-000000@us-west-2.amazonses.com>
 <ay1ZGQI2_qd0BVi6@lore-qca>
 <010101a2a9bcbd54-ff4dca94-5856-4122-beb1-3391e1ce4081-000000@us-west-2.amazonses.com>
 <ay-GyG8uqw-aCaA0@lore-qca>
 <20261228081853.51591-1-john@morkel.me>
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
	protocol="application/pgp-signature"; boundary="ee5yY69YQgJrJpEG"
Content-Disposition: inline
In-Reply-To: <20261228081853.51591-1-john@morkel.me>
X-Proofpoint-GUID: Ijh8h0hyT2mNkKVH9deBUPv1Bkh-sSt6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzMiBTYWx0ZWRfX0Va3TQqOn0TP
 bWuIT5VXWt9uf1dR4/6DINAzpZ842hUTXw0SgnRKgqHZIRVWe7jxO2OK7Q8qJ2xli63Y5so2uqZ
 VzzpgI1SGXiLMpxzRm76KCpWkMbNuPE=
X-Proofpoint-ORIG-GUID: Ijh8h0hyT2mNkKVH9deBUPv1Bkh-sSt6
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b34c2ae cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=V7fhSTsUpYQqxhHPvmxt+Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=MLws4Pq1pMjFJg6uAnQA:9 a=CjuIK1q_8ugA:10
 a=uKEG_dBJM6pFnpRKNiIA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzMiBTYWx0ZWRfX+K0j1EYazI02
 /v3Pm+XvPjymQx30d5WPNvCMlCdEugqIIfGIGs2QFfJdDnlznIjWQZUwO/WSOPt+btHqSfDZUAX
 c9lTSwdxxiOqt+7aHJhy9RifY9icuWRL/X4VJnOQJjw9doPB4Y6FLTpg5hj97itIAN+YsN6GY7o
 JkFdYn964e7pJDM6lRfOlKWjZnVau2EbK7nulaiwy6ukT2RqKgst0LGthRfsT83S6Fa1ELX/npe
 MR5dWLKFaljU+8eg3BbqsVUNDEtTjN5rjMa4pczgx3EBPLhVKm5L87a0foHR8Ofn8f0/xXHjVu6
 ZGj7L0ismR8QHyoIr+1Ztr5zai5nvOMbIoJAzdWanj9mdgJd+Gdb9pX3Jb02+cdWjONvXnR81r2
 yLpSMfmhwOR31vy0/ALBkXCM0R9UltRi26L52ic7cFrc2wRZsBrsu+R2kqC/WB5OK7+uR9MgcEC
 VD+85sZR2X4wyaNkS+A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300032

--ee5yY69YQgJrJpEG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Hi Lorenzo,
>=20
> > Thx for the report. Do you mind if I add your Tested-by in the next ite=
ration?
>=20
> Sure thing.
>=20
> > @Pablo: can you please add it in the next iteration of the patch?
>=20
> The GC fix on your branch (4dee04e2a041) matches what I tested. Could
> whoever takes it credit JohnsonRan, who reported the 30 s teardown on 4in=
6 and
> proposed the fix [1]?

sure, I guess this change can be squashed in Pablo's patch since it is not
applied yet.
@Pablo: are you fine with that?

>=20
> > I agree with that change but IPIP and IP6IP6 implement this logic. I gu=
ess we
> > can change it for all of them with a dedicated patch. What do you think?
>=20
> If you mean ending the path on the tunnel device, a separate patch for
> IPIP and IP6IP6 makes sense to me.

I would prefer to keep current series as it is and then align all the tunnel
implementations (IPIP, IP6IP6, SIT, ecc). in a dedicated series. Moreover, =
are
you measuring any throughput penalties with the current approach? Just curi=
ous.

Regards,
Lorenzo

>=20
> Would you consider taking the sit.c diff from my last mail in v5, though?
> On net-next, with the SIT device in an inet flowtable, I got software
> offload for "tos inherit", 6rd, 6to4 and ISATAP. On 25c33177bd0a all
> four took the slow path. Without that change, v5 would take away offload
> that these devices have today. If you'd rather keep it separate, I can
> send it as a patch on top of v5.
>=20
> IPIP with "tos inherit" and IP6IP6 with "tclass inherit" or an
> encapsulation limit option (the default) already take the slow path in
> mainline. I have patches for both and can send them to nf-next once your
> series is in, unless you'd prefer to do it yourself.
>=20
> I think I also have a fix for plain SIT devices in an ip6 table. End
> the path on the tunnel device there too, so the ip6 hook on that
> device sees the inner packet after decapsulation.
>=20
> I tested this diff on 25c33177bd0a with JohnsonRan's GC fix. As on
> net-next, plain SIT was offloaded in both directions. 4in6 with
> "encaplimit none" in an ip table was offloaded as well, which
> net-next doesn't do. The tunnel device has to be in the flowtable
> in both cases.
>=20
> --- a/net/netfilter/nf_flow_table_path.c
> +++ b/net/netfilter/nf_flow_table_path.c
> @@ -152,12 +152,15 @@ static int nft_dev_path_info(struct net_device_path=
_stack *stack,
> =20
>  				/* ip and ip6 flowtables register a single-family
> -				 * hook that never sees RX packets of a tunnel whose
> -				 * outer header belongs to the other family. Offload
> -				 * cross-family tunnels only in inet flowtables.
> +				 * hook that skips the other family on the underlay.
> +				 * End the path on the tunnel device so the hook
> +				 * there can match the inner packet.
>  				 */
>  				if (family !=3D NFPROTO_INET &&
> -				    family !=3D path->tun.encap_proto)
> -					goto err_out;
> +				    family !=3D path->tun.encap_proto) {
> +					dev_fill_forward_path_release(stack);
> +					stack->num_paths =3D 0;
> +					break;
> +				}
> =20
>  				info->tun.src_v6 =3D path->tun.src_v6;
>  				info->tun.dst_v6 =3D path->tun.dst_v6;
>=20
> I tested both tunnels in QEMU with and without "flags offload". I used
> a stub driver configured to reject all hardware offload requests. I also
> reversed the TCP transfer without the flag.
>=20
> nft_flowtable.sh still passes, but its flowtable is in an inet table.
> If the diff looks right to you, feel free to fold it into "limit
> cross-family tunnels to inet flowtable" (the title and message would need
> to change), or I can send it separately.
>=20
> I'm happy to test v5 when it's ready.
>=20
> John
>=20
> [1] https://lore.kernel.org/netfilter-devel/CAJobxikNqyuP36uH3BbmY_984JTU=
RwxO6S3255q3j_QQ2he-8w@mail.gmail.com/

--ee5yY69YQgJrJpEG
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHQEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCazTCqAAKCRA6cBh0uS2t
rE7tAPYlrN3sM7FFo4ZSSKOs+9FhsdyN69m8l9VJI0gX1X4PAQCZqjTvVCnX3fCe
4l6bcMSW4NdEHltVR39m8TZf9MOrCQ==
=uZf+
-----END PGP SIGNATURE-----

--ee5yY69YQgJrJpEG--
