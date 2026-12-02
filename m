Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796192249;
	b=gnNrJOAahjgi9Vctjf14w2ynDwUUc01cbarXpvKCZVIC9FBymBS2dCCfb5pOX7jiECa9
	 8PVFYc8TU9TZCpPnoFZhu3juUop6klCHJx1eD/Z/tXiW4ce28xVhLZVvKsP2nc+pvnLxX
	 6hfvYaTGAu2AZ5lqd6ekmDDxSTWqsjmCSqlyu0DpRkF9wN1ZJLcjDBQtyMt33if5y0qrh
	 tp5ZKlHLo5F6NDm23vrEm6DLFOVorWogJXDBEAA/VPNeYZmQ1+DGKjG8HUj4xoISS7Y+d
	 0MAJfTbZFqV/8HvupC0GEEJqy9+J1UvOnESb7lcNoOl/SdJltr8wmZO/GLZZNkUQylg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oOTjbDD+fwrmqY/jlYbp+AAwjppEHQZ6ULj2vku5nnM=;
	b=OsvUeKHAefZ8OmCeEwUsJRE/ZpYEBgGXDOwGVpzp5MEW2thbjbQbDFcvJ8joQTIoje/S
	 zovvzj8bgH0KtBZRMqEBhlkTkj8OfE/Jo1ISF2L19Wq6gpE1CX+H6IHLVawqrDYUV9E6C
	 PokqvamqWj/0Ve3XC/eVbR4t/jdB8EJyH62n7zIuebuc+6dk8zcGzHhFkXfh5rPyduqmH
	 usUxWSK/4i5uUXCdg7585YSZGJ4l5JNJg2VmeFshfsxblgJWgAnLNFBa1LaGUzwJ3W5Od
	 Ipsx7ARLl3jwlwfvCqsG/RVOt8fo7UzcvhldTO5Ksa7TSVDeDtmi9hC0XtiilhN9zXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ag4Xz8Vg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99599606A323
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 06:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99599606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ag4Xz8Vg
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so14666325a12.3
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 22:17:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796192247; cv=none;
        d=google.com; s=arc-20260327;
        b=TTT+/8ihpDJaMgbaWdqAr1eVku1J+TYZdlAQRMUE1BfDNLNlkQOHR14YyUNfFh2t8+
         xkcclVMmrfHsgHxXwkKC98JcEusesii/fik16GUinMyusl9AqKp7ulMUvSfEW0tLflvy
         HVLLeJlzrckjiAI4VtbfW2ZYSxtoT6GIHjqC8CGaFh5qOoTkMEX6HIoPL6dhPOPJz0X2
         AuMe3wNpPmsdbTx6PVSDXwgsFVVXyUYgz5T1VnrwlVcltOLhDCMw2k6xS91LKvtGad3/
         EjlkBDgmKbFGdsrlNHGNx2KuF3x//uhUpqpbnmLzzANrW6n2t2LjcnVT64QBnx+rNSdJ
         efEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oOTjbDD+fwrmqY/jlYbp+AAwjppEHQZ6ULj2vku5nnM=;
        fh=bHLsyGwGVDME6+sBX7qp/rezR91hPaRZQrN+/ZXjvH4=;
        b=QDdhq0Q/rY5J7ODu4zJlNAhxVcxheDwChprEgLT+2vOnRWqBxxmEy2IKGDlTOAMjTA
         vrKSc/lRo/3NzSvRquGgvsmXUBd0CVUO3NxX36x68xwuIcBublKR4T/Kg7sT0WvkyXxd
         W32VDdQAzXc6HHlnTI4ZUqjcUEFVok/88oQQMoxn1RPSF1DOs00gbkCvyrWJc5pHzeYg
         WsFcf6i18++myHl/CEXff2CVD5ZbBy4sSoRxUP6TDj1dLooHM6Z/7pDyNmX9iRwmeipI
         1It7Sgs3+EKVV6pgWu0Dg8yWBaAx9UFG+TsGSRGjvxSGytTasulhq/5ba/nuOBjA8LVH
         Hg2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796192247; x=1796797047; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oOTjbDD+fwrmqY/jlYbp+AAwjppEHQZ6ULj2vku5nnM=;
        b=Ag4Xz8VgWaJHv6lwpE2AlrjYxYnhKon91gmsfK5YgEsg4GeJUbinHWxQKFNQyMbeuK
         70lzqn+q9BzEyNIPFKJ4uNFDP69wCv0c0R1D+qBwl86Fl46f+Q18VHZNrEl+h9JW5YBI
         LY9YkJtop9a+LGAXkyjy2MwtIicGgG6gzww3kzU2dOGa9DZijJEzwXZoWrJENXE/+Fe2
         kdYE6VvMkfZ0pCwlG/cWS+LaEP/SmCZa17Y6SwD/ZW5YPmlEGD7jGsrVwH0t8RWdfFIg
         48eze9ccRKvfz9vO5Oe5YiNzkcJnNYFtAOmdvG4rfJ44hW5p8THJwLSzNG398HO1yZop
         E7iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192247; x=1796797047;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oOTjbDD+fwrmqY/jlYbp+AAwjppEHQZ6ULj2vku5nnM=;
        b=vjOwiATkaBJfa80ekZUS0M4yJFIYkF/n+XkGzE+fK+KKf9Ch97j5vzUGovYqFOMuZC
         rZX//KFCHesH3GwXDXU9ENfoMw+TrbcDBVccewSIZuCp+xXVo1fhTUUbRWkEslaLcC5o
         QPIACCWRGc2yEId7Bl2oLW10Q592RupjOMRoQuB1NllHfpDL22/DlbJSBgYJZJqliBib
         2VF57a1Teb3QlRQuDdz5xho049uu8PMC5FpRsmyUpnYp6DtvD9MbTlW8kSlaLvhEHqW3
         LMtr50SXzZeWDvdDtXBqDxbN8BoSmVDLRo0igsuJcpt8Uny9heWQYsfEP+cEE4BS1pXH
         NmDQ==
X-Forwarded-Encrypted: i=1; AL+hErEzeLhPVHOJJNLIsaqjP3dQaoSEGMe8+RAlZoFlBwIkHVZKxvyAG6ZLDvkr5r96DdRrRJjZHQ3BhoFc0OGaHwI=@vger.kernel.org
X-Gm-Message-State: APuU4Z++f8brSlE7MjkWc3NmQQZuU+7DPtQPK/+jDT7ylTbk9xVF3UW0
	HjXPrLk5UQsY25vccGkmKI959dxVNB6sECdK6MxyEvQBcDA8rDoLgvnLgaaXOAtbMa6PNMoMYr8
	F6+dvp9YYfEOJ78OG1OcE7OJ9C1AKmNI=
X-Gm-Gg: AZFdTZfa08nz4irXlHBJ6//5k93yfDhPZK4AWcfnta6qGCA10sAa2H/9QYasLA6QswT
	oVtK1DI2OpZgTahXiPzKv6oFXV/BtAZCOwAPgB+6zbAyM/tsoZdmubFD4vrTuyz21Wue4Yivsu9
	99exX2Mt4b3i5TBEdOWK/Q5MBcfDoClaHtxUIY8enTJf3LjLBR6V+876e1cm0e5ASA/eK876Y8H
	uiySVDwwPdhny9kFf0ft0MqtaHEJq2hlYtTLCnDsBgbsYpZb7do8bOCsR/QvwYzS8faqLIFC+Qc
	jtYjWpECcR0Yn6mIRFWfWVLHvyN4htj9scmq5ITo0ZNGub3BGF2DuPEcelV6FzY9DoSTVfjMxyt
	7c1DjpQeliS+CN5vrP43f8C58uUJyl/mJJaa1Z9148eAaI/5lfuocD+3Bch+npkiT6KpTLw==
X-Received: by 2002:a05:6402:c70c:20b0:6ba:583e:8ca6 with SMTP id
 4fb4d7f45d1cf-6ba583e902emr17392806a12.30.1796192246673; Tue, 01 Dec 2026
 22:17:26 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130050729.893-3-juanagusnicco@gmail.com> <179610295315.3146.15580051983330492569@kernel.org>
In-Reply-To: <179610295315.3146.15580051983330492569@kernel.org>
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Date: Wed, 2 Dec 2026 01:17:14 -0500
X-Gm-Features: Aa3M54p6kYXuJ2e_mkXYw3TW8dNAJe_qSgbQqTwWE4nxKF3LjnS7-1TBYKOaLfQ
Message-ID: <CACQ4AchvFKU4X0_VOeYSdUEKwLFa0Gvu1QNKw6OUDOFKuFOZdQ@mail.gmail.com>
Subject: Re: [PATCH net v2 2/3] udp: Ignore a connect()-set device in the bind
 conflict check
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, kuniyu@google.com, willemb@google.com, 
	willemdebruijn.kernel@gmail.com, dsahern@kernel.org, idosch@nvidia.com, 
	shuah@kernel.org, tpluszz77@gmail.com, brauner@kernel.org, 
	alice.kernel@fastmail.im, kylebot@openai.com, joe@dama.to, leitao@debian.org, 
	xudu@redhat.com, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> - [High] The fix covers UDP but not L2TP-over-IPv6, which has the same
> bug.
Duplicate of the one raised on patch 1. Preexisting issue.

> - [Medium] The commit message presents the cross-user takeover as closed,
> but the same victim sequence still allows an equivalent takeover=E2=80=A6

Addressed in note 2 of this patch:

"- connect() also narrows the local address of a wildcard-bound
  socket, which opens the same window through the address. It is not
  fixed here: connect() moves the socket to the secondary hash slot of
  the narrowed address, so a specific-address bind on a busy port never
  scans it. Closing that needs either a full scan on every bind or no
  rehash on connect, which slows down binds or lookups on busy ports,
  so I leave it for a separate patch."


> - [Medium] The patch changed udp_sk_reuseport_match() to compare dif2 =3D
> udp_bound_dev_if(sk2), the device bind() reserved, which is 0 for a=E2=80=
=A6

This only happens on top of the case documented on note 2 and does
not add anything. Severity is none.

> - [Medium] udp_bound_dev_if() reads another socket's SOCK_CONNECT_DEV
> flag, then its sk_bound_dev_if, then the flag again, without that=E2=80=
=A6

Addressed in note 1 of this patch, though the window is wider than
"within two loads" says.

The case in the commit message cannot race: connect() of a
wildcard-bound socket rehashes it under hslot->lock, which the bind
scan holds, so the device cannot be set and cleared during the scan.
What is left is a connect() that fails and rolls back, and a socket
bound to a specific address.
