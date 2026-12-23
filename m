Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068746;
	b=QkKS0yFhpef/HsnbfOE/Gr6jwr1ncJ+32baLC3vX6C5Sq5tU2SYG0K7X5Hxr+g4PpBlc
	 nrDQ5HKdRMr/fsQrN/vB/VHBulz170spm9vDLDOTmZ/WYgePVxa3/5x3qsgczFtqq/My/
	 u1eGFHGOAfgMe5hM9vt/nPTwLCWdewbLypqgNn+aRrZtN655T/oN/FIfeaVhYEf1vs3Xe
	 beIcjhxD0otGW5PIG4spIKhOyOE0AfUXaRr288ki84EpMS0brCgIvbfSMIQzG2M885xY+
	 cVkMp0ymnqUZvxIIl8rbBLHhRhZRZBHExpXBSzRC7JmDCXeza5LzzaKUS324uLAvu1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068746;
	h=DMARC-Filter:X-KPN-MessageId:Received:Received:DKIM-Signature:
	 X-KPN-MID:X-CMASSUN:X-KPN-VerifiedSender:Received:Date:From:To:Cc:
	 Message-ID:In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Priority:Importance:X-Originating-IP;
	bh=2dTKPZDQ/xzpqSGFugexWwsu0JlxY0YbFvcITzANWCo=;
	b=tAWiq5JjmBqCXGycHw1tlJm2uzFNlaX2zhX1X//7PWeYBBDdwRKrHZ7utTtWzCeiKsze
	 NQgWvZP7uUBn9f4o20W6B5VaOBEMT8ZXctqoocZH9c9cZ3yj6uWsYeNQEtR+cigbF4yhG
	 HsVQ6GNceBkH6V0QbpxRoY7bYxrOKsvpbCmOFlMWVHhe7LEzTzZAcQasRDV7dHvZAazCp
	 gJK9SVxcCwf+CGvZrCWdOcgA62+7BTBJRy+gdW1Nx7FLyW/2bePWKBQBmZezXODoSzqPa
	 MIyohk/YmyjNia4ZNGBWz0bC7NWu60cuSL4iCw1cF4g17f+xt2g6V9zTJ/O04Wc/sDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xs4all.nl;
	spf=pass smtp.mailfrom=xs4all.nl;
	dkim=pass header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=oCEaHOBm;
	arc=none smtp.remote-ip=195.121.94.185
Received: from ewsoutbound.kpnmail.nl (ewsoutbound.kpnmail.nl [195.121.94.185])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23567606A31A
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 23:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23567606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=oCEaHOBm
X-KPN-MessageId: 19f87f04-ff29-11f1-964f-005056999439
Received: from mta.kpnmail.nl (unknown [10.31.161.188])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id 19f87f04-ff29-11f1-964f-005056999439;
	Thu, 24 Dec 2026 00:32:21 +0100 (CET)
Received: from mtaoutbound.kpnmail.nl (unknown [10.128.135.189])
	by mta.kpnmail.nl (Halon) with ESMTP
	id 19f7a8e5-ff29-11f1-be6f-00505699693e;
	Thu, 24 Dec 2026 00:32:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xs4all.nl; s=xs4all01;
	h=content-type:mime-version:subject:message-id:to:from:date;
	bh=2dTKPZDQ/xzpqSGFugexWwsu0JlxY0YbFvcITzANWCo=;
	b=oCEaHOBmD4MXjknspkcLcKa/FNhN2v3J+8m8MO/02e3j9GbIAqNgYDQo1RRB07Arv6Why8O9VtIE2
	 jK38eSps2b4E8lpw0j17GujnwRfx3zcdQ6u+qHe4Eoa/6cW2m+Rk/0YtMuUWLovgo9WdOysqfZjsqk
	 fkRM8ssMZ5J5/27ie0vPOvvzuAWz90NjAsXgz3wMdD4vKuU8KeAqKt5ru5GNhJO+T0jbH7OHfPkTn8
	 GJcUPgjJDrdBxVrYBS69TUpcOHP0zTjVC9L00CmZWwrXg+1ORkQKiR/d1DODQm7tNBKqj+uL79epxX
	 Q5N0xIH1EZ1+5ZBx6KR6nPJ2cwg+S6A==
X-KPN-MID: 33|7IOP7SN18CYxRrhesW/BdBtqKo1M5C861xHHIb6XQGNvWBE3FeXMc7fAMaeYMdE
 vIsmL6SAnxW/c/U9N8aLtH7MlmZ8xefMeYsYusVxt4rI=
X-CMASSUN: 33|v5da3LQA8bVAswjmslKgma9qQciodBu4uoc1XKN8cLtOCJgY7SOYG2rFibzy5wE
 YvX0GgSJu8QWITdRKbuuXeQ==
X-KPN-VerifiedSender: Yes
Received: from cpxoxapps-mh02 (cpxoxapps-mh02.personalcloud.so.kpn.org [10.128.135.208])
	by mtaoutbound.kpnmail.nl (Halon) with ESMTPSA
	id 19ecd99d-ff29-11f1-acfd-00505699eff2;
	Thu, 24 Dec 2026 00:32:21 +0100 (CET)
Date: Thu, 24 Dec 2026 00:32:21 +0100 (CET)
From: Jori Koolstra <jkoolstra@xs4all.nl>
To: =?UTF-8?B?5LiB5rOw5qOL?= <yinshibai114@gmail.com>
Cc: Shuah Khan <shuah@kernel.org>, Hangbin Liu <hangbin.liu@linux.dev>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Message-ID: <115606149.2103591.1798068741885@kpc.webmail.kpnmail.nl>
In-Reply-To: <CAOhL8pYXekE4=h32FkqR8dzdQimTXu+GNh2JZM6AudGUaQiwQg@mail.gmail.com>
References: <179790647555.33736.13837188157915614869@gmail.com>
 <179802600280.3646083.1912140611308737449.b4-review@b4>
 <CAOhL8pZjPQ1Pq8xSnGOYuH67aHo2ODwNsOBXdMVgYvcbvYtskg@mail.gmail.com>
 <896628182.2064896.1798042031581@kpc.webmail.kpnmail.nl>
 <CAOhL8pYXekE4=h32FkqR8dzdQimTXu+GNh2JZM6AudGUaQiwQg@mail.gmail.com>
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


> Op 23-12-2026 17:32 CET schreef =E4=B8=81=E6=B3=B0=E6=A3=8B <yinshibai114=
@gmail.com>:
>=20
> =20
> Hi Jori,
>=20
> Sounds good, I'll drop this patch.
>=20
> On Wed, Dec 23, 2026, Jori Koolstra wrote:
> > Is there a reason you're interested in run_kselftest.sh specifically?
>=20
> Nothing specific -- I'm new to kernel contributions and started looking
> at KUnit and kselftest because they are easy to build and run locally in
> a small VM/container without needing special hardware. I happened to
> read through the runner scripts while getting familiar with the setup.
>=20

That's great! If you don't know, there's also the Linux Kernel Mentorship
Program. It's a great starting point to learn :)

> Thanks again for the feedback, and happy holidays!
>=20

Happy holidays!

Best,
Jori.
