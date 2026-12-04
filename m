Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796423692;
	b=eYhipMHwfjnh+x+Qg7ylkxnlsK4ITIoWTyp55CD7P7Cvs3XSp3HAVw/w5GRV6pv/TQn8
	 U18Zehh7O21trQQHWYld6y5vLNOE48USBdlovhTP2S47DQzg4l+wpSLr0CwJZd6oyot6h
	 LDRUXYEeT0EDf8GSih2bGs2q1jRJYBKaR+d/9y5QX80pGiSqAntdVFS18kU/wGdxyvmWR
	 aCt/R70SpFo5WSvrWJvo+U7iPHFgOpjNGHP1rjQ2FyfOczIcpV/tm8/1NB90+Kco2lcpU
	 5t2p2GElpSwe4UcowDSmHlUAUEoAqGXXxebBqmAJPoKpJVDMq8nfDzjcw2w0hqHMQFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423692;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=PmC0EtbRjNCIf5nk3O9FMldE/7hxW2bzEN/McQKiHCk=;
	b=AhDEQxwfkrHlSpDft29FG+dW7oO2UWGFrA1g5wXvzBvLHl0GkaHSf+q9RhvYL4bTeqr3
	 aK406t2UkzpSMIpKNOZ7SSwl5Lj5rvwcvIzu0PxWCxlQFqEO/nDSHR5TQB/XMVuy3VUG7
	 BO5zk55g1Jx+E2Rt/uhHg8izKhJAon9+qoBfsRleThfQjs9I0/xViUfuJqt5/jveNX46V
	 /FrbR0K6XnynJWLzlx2TwcKn89WBI22iLLW1GiJgjE+37BA2tp6S/VBVVoygpcFb4U8VC
	 6Ksg49XS+ds6LxHIob4qNberwD1qq9f1yGqRgh60ffwz2uLmp+LB4yOaGpyzd84jZjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=WAAu9X0h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B47606A32F
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 22:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11B47606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=WAAu9X0h
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4LebXS274106
	for <linux-kselftest@vger.kernel.org>; Fri, 4 Dec 2026 14:34:51 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=PmC0EtbRjNCIf5nk3O9FMldE/7hxW2bzEN/Mc
	QKiHCk=; b=WAAu9X0h1SLmDDHBTwQgWnn6VLCHvTHR6XgTr4UtHwSRmPOeZYwBD
	cmOiBeIlWyXU5VsJyakVqjoWTzCi/c+/FEUTSl7uLIzmvxM6zReCAzkWUwE/q+15
	07qCZwMbnWNjByK/+6xRfGD8XoaGROo4oHoaDTFK+L18ICIbXxGoWScc71+xdzsW
	ChyK8YZYS1e3WMHYe2DmxbOHe1jHMzmXaHv3Tu8KnXGz2NgmQ/OydFbxOMUA1wi2
	sHyJQd1Woe0iCcPMZag9Mp/GG5qhcI7w8hjs9XUzgqGuqHhf6Rvyny1zpJDnQkau
	k/LPv58bdV2OI615TvUQL679W7Yy/+vPA==
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jc3tq99gq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 14:34:51 -0800 (PST)
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71be335b7b9so1553390eaf.0
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 14:34:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796423690; cv=none;
        d=google.com; s=arc-20260327;
        b=feQzvwMj5ek+blml1BqkylBB0+IvlZzzUe6NtLE/cL1JP92Az2XMKxIFS5rOR42kGL
         44CbMw2LfQAud04DUyYvEhgI0VHk4gFOWWRrRC6LSfI914OwX58iYH7Ne4JzhgNd7Bdn
         RjSAoqDLapGQqaDYK3o8tOj9W+6zNcpQwxP+ejmdiAiAVCjK7YfPNlzf1G7UuXBP1EsS
         gmGdJx0+jg9NJy3pvxLI+2/1thtgllvO3BzWeIIqfHWRUKm3o0M7Zx3jMhMUfwsBC2ca
         Qm40G0FKxLeMET97Pv/9HCFDherMKPoUfx1FCFuu/Pp0LdVboJrXNPX0csf2dr9vLlMh
         V5NA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=PmC0EtbRjNCIf5nk3O9FMldE/7hxW2bzEN/McQKiHCk=;
        fh=IOUtLYbF6poWuEkjNATwjE645PwRA43IVD0KdGz9WIo=;
        b=XxuiJvh1f83XkAFTCuDoa86xnHDFYl44Xm6u9J2MUNmrOrRwPIlK6KVy0zP0yPAfL7
         qj7oMECi1cejCd7zmZ0g0nQNVjTgoA7UMQoUDdYmigJBJQZpWMyHLgFVxjpoZ87HvhMq
         jI+aVp4sih/z6keINbG8yrj169o8FbM2sMTyjNVhY92QOMzDiJfc5uT+oOZAvVnP1twt
         D4I1pvcRD8fVWN2Of1JwU8unqzvJWXH/Ym08/LEMQye83arxQVdNM4fnWolGRz0AOKTf
         tNIAouKW23vyAQ/2M7itDzmU8dAhEzHo7Q1dQ480gOCLTSnQi+AWKyYzIP3wFXAgHOkK
         1kRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423690; x=1797028490;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PmC0EtbRjNCIf5nk3O9FMldE/7hxW2bzEN/McQKiHCk=;
        b=rJs4AsdQGqYbRkSb4DQXMeterRB+7IFmlIrkb/c6FnpObVNJM3a/5gz+++379kN0QR
         KFBgJd/GIkBRI8LuuY9ho2CBfFSVNBqe+Z2jMv+HJ1ocq89kosNgjGNp7OWWBkij/xnU
         eikLW/RpR0z+RmJJP93h56lh5ac3qwq42FuOkazk0flTVLSf1QFk7W4f1/dR4mgcHOqm
         E4aDs55bP6LFhZ8YIF/AB+62FMkkoQ0sozPKVNvGOJVD/psdXjTlE1FkRQL/V/v9K8fj
         tntL0mG5v3/bg5XAX9r0GdYxhsao89Gv1vVWA5LcMiVZNgWua1FGn5waBoArQdapAFcm
         RqaA==
X-Forwarded-Encrypted: i=1; AL+hErH1k1k1BBuX+r+SIhr8eCgkcqNpej7MAEPOOLk/cIJNumwdiQvVc77zcujv+5kolHdTXamdY6L+auqsQhjqsdo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8w7Wea7MRuyIw/x5SM9mY9mILz82HS8ioxbqUfaQdzxUgdnfUm
	i7Kndu8Kbud9+BGGpCNfzIAscsGak5bieLv3F0ktHI343oG8zAKquBvuDUJSkOwNRCuYAwv60cF
	kER3SWCGIim4wule2TmZtrm/YXaEDjHgsaGkfuL0OSAy9DVOKS4LK3Qmt8KJjKeKP96rCcGzVek
	Ld3KNnggFmd2ry6odoTPDlou4FdR4IJ4tZCf7RE/hdSjg=
X-Gm-Gg: AZFdTZdRM7xhPKNTu/txUHT1pL++4p6nwUvY+MpSXjiqLeYBNDSLCi1A8YMXzGayt7U
	+uWcvqNY4TAGpYG7cbdPei1ytgTOP/Ta0tW3HK5ZIzaxBX4N3wUujcaNvmZjzVwwBqrNIx2ss+D
	/MRmAE82O2rE8qfqZhkM2Zli8jl5mVrZx5OYTqUNnhaP85fZTgOW3xSnfdFqHduTzxH0gVLPC8
X-Received: by 2002:a05:6820:a286:10b0:71b:1715:7cee with SMTP id 006d021491bc7-71bf208751dmr2472359eaf.35.1796423690429;
        Fri, 04 Dec 2026 14:34:50 -0800 (PST)
X-Received: by 2002:a05:6820:a286:10b0:71b:1715:7cee with SMTP id
 006d021491bc7-71bf208751dmr2472305eaf.35.1796423689907; Fri, 04 Dec 2026
 14:34:49 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204162723.755897-1-bjorn@kernel.org> <20261204162723.755897-10-bjorn@kernel.org>
In-Reply-To: <20261204162723.755897-10-bjorn@kernel.org>
From: Alexander Duyck <alexanderduyck@meta.com>
Date: Fri, 4 Dec 2026 14:34:39 -0800
X-Gm-Features: Aa3M54o6VJKQJP5HjuxSPdkdWaLAKIfPR9t0c7N3ScWmijNKpVaVVRie363XQNE
Message-ID: <CAOqJK24sBsJTVd2d+dkKnJM6UJcUhWCFLqoPcenxNGDa2No5EA@mail.gmail.com>
Subject: Re: [PATCH net-next v2 09/15] eth: fbnic: Receive into XDP-only
 memory providers
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Andrii Nakryiko <andrii@kernel.org>,
        Eduard Zingerman <eddyz87@gmail.com>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Nikolay Aleksandrov <razor@blackwall.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Ilias Apalodimas <ilias.apalodimas@linaro.org>,
        Magnus Karlsson <magnus.karlsson@intel.com>,
        Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
        Donald Hunter <donald.hunter@gmail.com>,
        Alexander Duyck <alexanderduyck@fb.com>,
        Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
        Mark Bloch <mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
        Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        netdev@vger.kernel.org, bpf@vger.kernel.org,
        Simon Horman <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
        Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
        Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Emil Tsalapatis <emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>, David Wei <dw@davidwei.uk>,
        Tao Cui <cuitao@kylinos.cn>, linux-kernel@vger.kernel.org,
        kernel-team@meta.com,
        "Mike Marciniszyn (Meta)" <mike.marciniszyn@gmail.com>,
        linux-rdma@vger.kernel.org, linux-kselftest@vger.kernel.org,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: _VTX5oA5QgwUn5fo17bc5w7V_t62AaBc
X-Authority-Analysis: v=2.4 cv=HovjiETS c=1 sm=1 tr=0 ts=6b13400b cx=c_pps
 a=lVi5GcDxkcJcfCmEjVJoaw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_1IyUuN4QrATX339ibzo:22
 a=FOH2dFAWAAAA:8 a=HabI2mT8BcBX9wMcOLMA:9 a=QEXdDO2ut3YA:10
 a=rBiNkAWo9uy_4UTK5NWh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA4OSBTYWx0ZWRfX4Twln/dtBg+Z
 BZzcldHHBciJxs1RdGaP2+qJlu2SrJFWy+/A2rsH2+ur7Scrv0OH2cBsPb0cWo7eZ4QLndhHd8M
 pIb3/ZqUDUxgoWk8+hhnnEDUtY1dmOY=
X-Proofpoint-GUID: _VTX5oA5QgwUn5fo17bc5w7V_t62AaBc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA4OSBTYWx0ZWRfX2GxT6haesJ1A
 moOfhCtkznoBxCAloJlFcsGe43n/g7aZp8yPtrpC5tX9W0xZhVZj6BF2QFwLKdKmvs7PvvcynP6
 eK/IrqcEdqzpJTkFltcqBiI8CtHcYmOFwbTrCige6hesRQCFzmzoPJx/empzE9CM0GyQs3I+Ma6
 5wRY9qdjpQHj/YHznUw9m3yVoV2nnMwY7MPbvA6Q+/tX5pC9uRXAZaXky9e0si2JLetZJ41yXaU
 uKi2Y19Ug41lGIED7s3Lkvleio1jXCIiTcw3EGL7heNjP5Hp98CwHIRGpjhh2bZEPTvT8L7IV3e
 HY2l83UwvJbq3Ley4zhFxIS0EgFWQv5JGc+/jZ0yJ8O8LKHixqWL+wL7m32BI9AaW6c8IWUKH8u
 F8AmArYxEqv0QSNe7T2K/sEjhxedtBtwDTHD1RQOpH8zMWsW5zhLfhgzGFmuWCdxD0cLUsrX7ph
 6W7sE4He43iYg0X9Ebg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01

On Fri,  4 Dec 2026 17:27:14 +0100, Bj=C3=B6rn T=C3=B6pel wrote:
> fbnic still handles RX heads by page address, so an XDP-only provider
> cannot back its RX pool.

[...]

> +static bool fbnic_has_xdp_only_mp(struct net_device *netdev)
> +{
> +     unsigned int i;
> +
> +     for (i =3D 0; i < netdev->real_num_rx_queues; i++)
> +             if (netif_rxq_has_xdp_only_mp(netdev, i))
> +                     return true;
> +     return false;
> +}

Not a blocker: net/core/dev.c already has this loop as the static
dev_has_xdp_only_mp function. Exporting it next to the
netif_rxq_has_xdp_only_mp function would save drivers a copy.

The rest looks good to me. Heads go back by netmem through pkt->head.
The rings are filled and drained only while the NAPI is disabled, and
the FBNIC_INTR_SET write in the open and restart paths runs the NAPI
once after the queue starts, as PP_FLAG_ALLOW_XDP_ONLY_NETMEM asks.
The fbnic_pkt_tx function still finds the head with virt_to_page, which
is safe only because the core turns XDP_TX of XDP-only buffers into
XDP_DROP.

Reviewed-by: Alexander Duyck <alexanderduyck@fb.com>
