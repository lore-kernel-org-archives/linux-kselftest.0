Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042040;
	b=4ggXO+EotmygH7JyAtMZ3yxjdjKeUk94rEfq/VZEHZI8hhp5LE62y4W7zd1fhJRlY26o
	 PdP5C1889MizHVi3Ao/AbsNoQqEDxW/qE1B5O/AnIGtsi6TSM0L+SzxzLq2vfJor+OyTP
	 nnT8IKH+t29xQMm63ARMA9qVMg8MrhTSf+tDJUTh+7BvzB/xdBTrcQ5PvBgkufq9B1Nwm
	 aUvtDQesT3PvurOhkTPrFYb221SxytRnCGC4XQ55ThF0ghSLzZpKyN6G2EzcEHazYG//a
	 zz03SmqVDCaRk6yR/6bLgR9ZzmhO5tw9VyB+svOIx5DmQGHM3NohOTKspA8RILO7M1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042040;
	h=DMARC-Filter:X-KPN-MessageId:Received:Received:DKIM-Signature:
	 X-KPN-MID:X-CMASSUN:X-KPN-VerifiedSender:Received:Date:From:To:Cc:
	 Message-ID:In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Priority:Importance:X-Originating-IP;
	bh=DXLE+DFAQvZyv9xTkKrrosJQuUJfIjWZRDv8LworcKE=;
	b=2a8ky3B1+hAMW8aC37KYQ8XE984cdYaYAItrJGJ55arwyRSxAZ+Km6y2gQqijlEjFrRB
	 AUmFsVtI4XdDR5hP41+TaOI2zLYe0SUX8ELZvaSNbucIfrQsE860WMnXRFjlqJ+AsPqfN
	 g9LjOkQuNBgks9Yg4kVp87aZFVblQyDDJVKsIts0MR5sBYYk6AwCzJHBTnaqsQPQnSdPM
	 fTRpvy9x1iznme0vF8+UVs58QW2ds0BZ4YCJMEx0iQxN6ma5Vl/2wvM2LVAPkFzVATFEp
	 pSL5V9bxv8ORSLluc/+2hhGZPNLUk5EuRO7OqjMqS37ESxs9BZed+9qfYP9jxlTeDKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xs4all.nl;
	spf=pass smtp.mailfrom=xs4all.nl;
	dkim=pass header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b="s4wA/azY";
	arc=none smtp.remote-ip=195.121.94.185
Received: from ewsoutbound.kpnmail.nl (ewsoutbound.kpnmail.nl [195.121.94.185])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EBE6606A31F
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 16:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EBE6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=s4wA/azY
X-KPN-MessageId: e9649156-feea-11f1-964f-005056999439
Received: from mta.kpnmail.nl (unknown [10.31.161.191])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id e9649156-feea-11f1-964f-005056999439;
	Wed, 23 Dec 2026 17:07:11 +0100 (CET)
Received: from mtaoutbound.kpnmail.nl (unknown [10.128.135.189])
	by mta.kpnmail.nl (Halon) with ESMTP
	id e963576b-feea-11f1-b8b4-00505699891e;
	Wed, 23 Dec 2026 17:07:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xs4all.nl; s=xs4all01;
	h=content-type:mime-version:subject:message-id:to:from:date;
	bh=DXLE+DFAQvZyv9xTkKrrosJQuUJfIjWZRDv8LworcKE=;
	b=s4wA/azYPBuP2lCzdEYYASsTMS3Of41sHmQFV+sEsJSh1imHRweTzW5iQCpvCzwzTGHLDbvJqOI0N
	 kOxMM+mEJc7yAmnMkjI5u1spn/tQ8lWKN5vjQ0y5CSMBL2ZiGlhB+0DunQ1FPfELyn8hMPPjrnd/BE
	 p7KXvstwtVd3W4VB3xDI6Al12ZChrYvFW5J/7XtgDzs1Q7+ErKG2tc8NsSfpnUZrcfLl+93UQ2rI5W
	 sqwn/PR9d/3RUA/unhw2tbPFBC/yIjhJVEm0tJgLIGbtmD40sY1Mr+PpIeR4sU3Z0Q5y72V8QhNWF/
	 FvIbzchJIUvjGP9wK4+oq61Bi9FK7Ww==
X-KPN-MID: 33|6LdI0/mTDUBIDsr/RccNa5JeDFPM/MqudGYeKJrJOfEGNTXJ+D4/tCTsG5/zGax
 f5rb4OzCAYWXovcuX3zBTct/uXHdSb1G+MNaTpuFwUyE=
X-CMASSUN: 33|hcZVmNdukCtqP+ZwMAyyv0lG9rGeVMBeGNonuCjND5Xbary6gx1rCxkOgtWmlUg
 aik729rLHbX7RWPZrpxKAow==
X-KPN-VerifiedSender: Yes
Received: from cpxoxapps-mh02 (cpxoxapps-mh02.personalcloud.so.kpn.org [10.128.135.208])
	by mtaoutbound.kpnmail.nl (Halon) with ESMTPSA
	id e957ec6d-feea-11f1-acfd-00505699eff2;
	Wed, 23 Dec 2026 17:07:11 +0100 (CET)
Date: Wed, 23 Dec 2026 17:07:11 +0100 (CET)
From: Jori Koolstra <jkoolstra@xs4all.nl>
To: =?UTF-8?B?5LiB5rOw5qOL?= <yinshibai114@gmail.com>
Cc: Shuah Khan <shuah@kernel.org>, Hangbin Liu <hangbin.liu@linux.dev>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Message-ID: <896628182.2064896.1798042031581@kpc.webmail.kpnmail.nl>
In-Reply-To: <CAOhL8pZjPQ1Pq8xSnGOYuH67aHo2ODwNsOBXdMVgYvcbvYtskg@mail.gmail.com>
References: <179790647555.33736.13837188157915614869@gmail.com>
 <179802600280.3646083.1912140611308737449.b4-review@b4>
 <CAOhL8pZjPQ1Pq8xSnGOYuH67aHo2ODwNsOBXdMVgYvcbvYtskg@mail.gmail.com>
Subject: Re: [PATCH v2] selftests/run_kselftest.sh: Report failures for
 missing collections
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Priority: 3
Importance: Normal

Hi Taiqi,

> Op 23-12-2026 16:17 CET schreef =E4=B8=81=E6=B3=B0=E6=A3=8B <yinshibai114=
@gmail.com>:
>=20
> Fair point -- I spotted this by inspecting run_kselftest.sh alongside
> runner.sh (which already checks for missing test files) rather than
> hitting it in a real deployment.
>=20

Then I would suggest dropping it for now, until this happens for someone
for real.

> If maintainers feel this case is too unlikely to warrant the extra
> logic in run_kselftest.sh, I'm happy to drop the patch.
>=20

Is there a reason you're interested in run_kselftest.sh specifically?

Best,
Jori.
