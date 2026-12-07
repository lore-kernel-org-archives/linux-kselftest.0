Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681872;
	b=Ut6FCz4I3XKO6pXVkmi8fAF0zUrwecicEnqkrur2GWBTH9utJpzgpdZZLLs7Akbr73ee
	 day4ZW+iT7QP21e0MIkf+SnNRRb0NR78d6fQm1MHbXTXhkhhlhQDiyPbAGw2Fdw3EAkxO
	 c0ajPu7QXgyEXZN0UdQH4g8+wdrAK/x0v1E2eYwGIm1O3mgS5iVi5TZDCHGvQY5ELP1Ob
	 xdSfjgGyPaOPnbf1o7M3xKPdJ9ieX0+KwQm159M3vnM3VLGDIMm8onfFPRfT79tB4ajOo
	 jA9qBFEWenG5bWSZAnOxHRdlqKdFGZLSS9ycJBtryWgFMmmrpZKl+F1ng+BGdJ/ZAmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=eE4Z0FrfL3vTlzAkszagWKViMzDUIVER2tSg3yLRHBw=;
	b=rib4C5FeSOlkgkLXiA0QzGzhoUegx7TD9UF4PCohHt7lv7mcefX8wEknp9qme7wXt9xZ
	 CAnbvB7sSjqJDD1923ggmkRBz7Of8nx6uvrbzxAfUuFVsxlxQ3LJC+ct3LN8KZC9cMgVE
	 y2AJviJ9jktehVofaXGok386oWhFTLV3YWnMLujPkqC2nQ2gvFz9Yl4H6alzID3QNbBad
	 NV2bXfUiUb0bh54td2JzealJ3OeGnFOwz5apesdnqmzphmncSSmAisdIwhCBtWGgU9wAS
	 mvpdSRbL/+fxsYtQFm8LntV5ufrbNHjp9ITI7cFyxQIyGjQfsNW4B97j47KBAFQnH8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KwbNwpET;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCEB6606A32D
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 22:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCEB6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KwbNwpET
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso3397840a91.2
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 14:17:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681871; x=1797286671; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eE4Z0FrfL3vTlzAkszagWKViMzDUIVER2tSg3yLRHBw=;
        b=KwbNwpET++Xe8j4tYc5ApGAP0R1WO9tX3cMk1vSzqkzA+ENh6MAzbaskaQucTEh14B
         +kFsfYuJaAe4XoFjZr4lQ9AT7tzfUfm6yN7nvjScLNJOh9ZZPbNIybfipIUtdvLENBuS
         PRTX5NyGXkoYBA5HX4RewOz9jHHQvLQv10i5+pDX9Oil4eLcyNCOYYwDFT6HfTZIEVv/
         xn0u4y8NwQmBjfxHksY6/rd+w2dRErb+MXyYNNpv/0jqnnSrDt8rBP8XFuUL4BI3ZvWd
         nmXZjv7S3u6A8IzoYs4MDa6hV/iLJAcubJU+FUViF7Zqyq9JNUPPN2xNGH805MC8bWso
         X6zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681871; x=1797286671;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eE4Z0FrfL3vTlzAkszagWKViMzDUIVER2tSg3yLRHBw=;
        b=f5s2vtrbEz/2G2wr9ZtedtCcgAmLK0p3ZHAQ8LAOwVTbVMIk/MEiWw7BJDcLtiFrV3
         cHLiFOKhyaAgMcxRYy+Rk1o5cTGA1UdCfRjzZSsA7SuDIIy2KOfsrQR25KXlVe6Gl3BT
         /W3OtX1l1lZumAeaQERby2GzT1IevRr06uEfa7fJKkzjch30ebkpDFlVyr51uXzHqXgj
         d2HPKHJbMjVGGK/FyY1udjkZlUBDlsstGNaqgS1+eFwltmGHt6bB6VbVA+p4Brw4XbLF
         cB3vk4k3ClqE7FRHIow4QU2lR75ZaFpaNngwLc0HHtmyD0y1ryFaGxxYyKONUt4faIJS
         dBrw==
X-Forwarded-Encrypted: i=1; AL+hErFEr6YzVDZKyAqjnyk8xEsqCHOq5555Yrgtood4cJTj2hUv+091FMFXETPN/leZPJM4YQH3ZZ3Em8OCvusDkAY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEygTQWkHEyqX2jx3KpjpVZOdNuW6x3UxZz81u4wkXVGq5NNSLL
	zSLT3akzxsm2B1JPtRCEcDWLPqIS77asLgovGPoa9F/qLWy51EJ7vSitASemX6DeijyFFzljqNO
	lUngifQ==
X-Received: from pjwt1.prod.google.com ([2002:a17:90a:d141:b0:3b0:944b:61fe])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:248e:b0:3b7:e5d2:6378
 with SMTP id 98e67ed59e1d1-3b7e5d264fcmr3845023a91.29.1796681870979; Mon, 07
 Dec 2026 14:17:50 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:32 -0800
In-Reply-To: <20261105020104.2507083-1-dwmw2@infradead.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261105020104.2507083-1-dwmw2@infradead.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668083789.57053.17425982831334596424.b4-ty@b4>
Subject: Re: [PATCH v2 00/20] KVM: Use atomic SRCU for gfn-to-pfn cache,
 reinstate guest mode for x86 nesting
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, kvm@vger.kernel.org, 
	David Woodhouse <dwmw2@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	rcu@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	Paolo Bonzini <pbonzini@redhat.com>, Paul Durrant <paul@xen.org>, 
	Vitaly Kuznetsov <vkuznets@redhat.com>, Fred Griffoul <fgriffo@amazon.co.uk>, 
	"Paul E . McKenney" <paulmck@kernel.org>, Kunwu Chan <kunwu.chan@linux.dev>, 
	Kunwu Chan <kunwu.chan@gmail.com>, 
	syzbot+208f7f3e5f59c11aeb90@syzkaller.appspotmail.com, 
	David Woodhouse <dwmw@amazon.co.uk>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 05 Nov 2026 02:00:42 +0000, David Woodhouse wrote:
> From: David Woodhouse <dwmw@amazon.co.uk>
>=20
> Based on v7.4-rc1 (kvm/next doesn't have the atomic SRCU flavour yet),
> this series:
>=20
>  =E2=80=A2 Converts the GPC to use atomic SRCU, ditching the rwlock which=
 was a
>    scaling and latency problem, and which PREEMPT_RT hated because it
>    turned the rwlock into a sleeping lock=C2=B9.
>=20
> [...]

Applied the selftest fix to kvm-x86 selftests (it was actively problematic =
for
my test environment, I just never mustered up the will to debug).  I'm hopi=
ng
to get to the atomic SRCU stuff next week.  If all of the AI datacenters go
offline, I'll definitely get to it next week. :-D

[07/20] KVM: selftests: Actually deactivate the HVA-based shared_info cache=
 in xen_shinfo_test
        https://github.com/kvm-x86/linux/commit/91ae78e7232a

--
https://github.com/kvm-x86/linux/tree/next
