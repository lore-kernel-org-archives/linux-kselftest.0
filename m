Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495295;
	b=T5vSXpLW3FpwSHztfr1BtMU0y2q+c+GgQfkXZu87PDH82mwlLT67Khjupq2eoYwe3JX5
	 +rEW1QetdnF1BhSPdbORILoylMTGAJ9IuB2wXm/emDqXU/B23Tj5vwiXjr20xhwv5G7CC
	 WluI/7ARQeDNaw/2Bs11Ey5Zce9vGWoNxBGI6kIMvtilt2XktEA8ZFw3tO+UfSnGpzHtR
	 rf3T95fuCOy5AmVgyx8ullgZrs5TYyPMC7USsU9O//Fy49QgQ7Weahu2mqmCqum2Al8Sg
	 9KTE3/x0FT2mYrme9ZnUu+d4D00Uvx66Boaktz7k/0sd4WA3YnqD4Y1WtBy9dZeVz4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495295;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy;
	bh=paTDAeBQm9SCQ/aC7DVI4ph7I1SbHSQNPwzuCRKSyH4=;
	b=2NLnPt+lqh/cvP0i1oxhRjNaTtitgBQ5hg60Z09pRMc9smO3C9KCtge4OvgVS9/vnlDM
	 zEZakgpg14syDBQOSXI4sQ/4XjsC5gsuWxgtAmzV8i4kLrCsCoDvHF1vJojOugiCgZ0A2
	 /1Cx2YXJgHTee8l59wUom8BhfpbhmUei3KDRMop86lWDx99JMyFsBVduvl/mmBrBlZ5Qv
	 2/5VAzTEgHxgSh3qHPiSNLKK53sphn355+QwJBYcEZttc9EHpdG27agG0jgU/M/WEhabP
	 R4TEGfMUmyP666JYo7qczTF5pgfVObA0UWYkCtqVYYek4YiKpkJUF6ZWYdxdVhsfgfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=cbmsVE2e;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86910606A329;
	Thu, 17 Dec 2026 08:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86910606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=cbmsVE2e
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id CEB1120754;
	Thu, 17 Dec 2026 09:14:52 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id vII-GLaHsyQc; Thu, 17 Dec 2026 09:14:52 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id 29CB4205CF;
	Thu, 17 Dec 2026 09:14:52 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com 29CB4205CF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1797495292;
	bh=paTDAeBQm9SCQ/aC7DVI4ph7I1SbHSQNPwzuCRKSyH4=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=cbmsVE2eemLLhecdMJwafAlkNmVTaAI4nWjtc/Nadzlre9DkzDIpGEBOHA2TiGCsw
	 MxZXC6NBjWukXkHaoVOvKY5VtawLEtX8fQuMb2fWk12JZkrnLY0jiN4hj4flbxYJTE
	 hju8euRHLJ9s2Ebh2z56SL0eWm+Do2UGjkGw9kqDZS2J18UtSOgrH3chMdCwkVjIv8
	 3Qt0R7jC0t8VqU/6iBoaHZXv0zePnexFzcQVFQ09I8gqxPGaHF+23TDBTkzlVwkErT
	 HFddFBw1SDDm5rwNW7VudOkTjEclqKK2+3XoGpGpxnrcA+u1wlSronEylP773vE/t+
	 TssW2oZuItn7Q==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Thu, 17 Dec
 2026 09:14:50 +0100
Received: (nullmailer pid 2875626 invoked by uid 1000);
	Thu, 17 Dec 2026 08:14:49 -0000
Date: Thu, 17 Dec 2026 09:14:49 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: Ralf Lici <ralf@mandelbit.com>
CC: Herbert Xu <herbert@gondor.apana.org.au>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan
	<shuah@kernel.org>, Nicolas Dichtel <nicolas.dichtel@6wind.com>, Sabrina
 Dubroca <sd@queasysnail.net>, <netdev@vger.kernel.org>,
	<ipsec@lists.linux.dev>, <linux-kselftest@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Antonio Quartulli <antonio@mandelbit.com>
Subject: Re: [PATCH ipsec v4 2/2] selftests: net: add a test for xfrm policy
 removal
Message-ID: <ayOZ-aOoR7-o4DLQ@gauss4>
References: <cover.1796810617.git.ralf@mandelbit.com>
 <d0446c928d1257025f200b2e71bf8cb5566518da.1796810617.git.ralf@mandelbit.com>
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
Content-Disposition: inline
In-Reply-To: <d0446c928d1257025f200b2e71bf8cb5566518da.1796810617.git.ralf@mandelbit.com>
X-ClientProxiedBy: EXCH-03.secunet.de (10.32.0.183) To EXCH-01.secunet.de
 (10.32.0.171)

On Wed, Dec 09, 2026 at 11:37:53AM +0100, Ralf Lici wrote:
> Check that a connected UDP socket that cached its route through an allow
> policy stops sending in plaintext once that policy is deleted, deleted
> by index, expires or is flushed.
> 
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>
> Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>

Please submit selftests to ipsec-next, even if it directly relates
to a fix. We need to care that just important fixes go to the
ipsec tee at this point of the development cycle.

Thanks!
