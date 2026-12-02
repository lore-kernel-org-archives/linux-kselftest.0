Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172948;
	b=QB0Czv5PwTddNsJH2LkDYFZnDGCSJIR/kikdvv6tboXRtRfn+uKUO+zTv526xvEy4/5Y
	 zNQcWm2XHFaIwIyslEKkb2VZIAjVVPETgcJ+YaVfiltx4XEBO5rhuar1QfYqv6oR/dqZ/
	 ycmlFKlyPNJFdcbJpuzHtX9izL+8L0qfLJMcZdUs2svBU3oDry3WpEkm5UN52eQTwpeR5
	 qRPuJmu+mMvkUa6xvJgKv+cL19R5UMJh2tPxc4ToXraJPESnjKB+wi9hR+MSPjxJw7s12
	 ZI1vMIGOThOoLrgeJ90PWDE1brPpb1xZdooushGnUrY/HEuZShlZvywuny6Vovo/lFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=OAmd07G+kn76Kw0jFkDFyZCDFfQTfJOa+Nq2kdy3m7M=;
	b=laa9tkllmT6e+ogRJv+MMlL5/cbR4XIpTchTJZS25bmTBTT2YjWfLBLjojxQ0JzK6Q3m
	 Svyzg848GVWOrgsY6ferv+BAm2HL5ge1Bq8pBmDjujEGQcalU4ZD6OdPExkZzhOoNyX52
	 tVagLeMPPPrqmp+9GSw7aJZcbqTHU9n4kc4DQtUjXu47+DMmtq7WNavQ4GZIb30DTtnF0
	 lEvaZZ6t2ak/rjj5HWxSWQ1gq2xCjFX4EsiVOyd474cgQFreLyAME14RE076qtFe/YRrb
	 OEnoDP9A4L6mP1I3+mVKvjRa0rBSLHA1NsCBO7e+rFJghcHuVQmWSXeOl1I0BFIr7ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ajJRWypi;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8854F606A322
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 00:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8854F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ajJRWypi
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-89f84753b43so9843604b3a.1
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 16:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796172948; x=1796777748; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OAmd07G+kn76Kw0jFkDFyZCDFfQTfJOa+Nq2kdy3m7M=;
        b=ajJRWypidgDV9bGSfuTARBsHIHyZIFyV/tpLBXTOd/C/yD4B3+X67saXlsksmUfBpW
         bDAXDKlDLbpUmy48oTbPgaaS8Ii+Znz/Yne3SbTiPOEkWDyhBhCi9140ifmiKUP1T7D6
         7SyA8pIhQVOi60HlSzBLkyvOUeo7ILSiEeky8XEZGlnI+y6BRVNRyH6yCMPdS+nB6lls
         WwK+McCBQIJSL+iMoQMDNY2ldeeKiFYoVWQySWC6oFBuVFqpQKx8S/M7wf0Za0nKhzc2
         ntNlFsy4ro+zKP++MPjyDiWugHbt7NKL89+NLfK/yK5RQbesbBfrdTvf7trUD8ZtR9fE
         Banw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172948; x=1796777748;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OAmd07G+kn76Kw0jFkDFyZCDFfQTfJOa+Nq2kdy3m7M=;
        b=K6QBpN/QKnxc8VO+f+HwY0C87X5As/+PEoZzS6qYh+9i+b38doaJJbmdflOGJ7AXOw
         6yQR6apbkavV/n+1Uia0ezFrzhA+ommDA0ZmmYL3eZHSKfDinxYEOWFvSoc5qVqOMFxe
         udGiOSB4b13l5k2cT+jrTPC5xh1X6Dcwckb73MXHQHqJn24598Rz2QYyHL1fSG7yFN2R
         beMT7PNH2URIrXvKZTm3RqQLKF6UxzkMMT8q5jmKEG9Kwa+LdduIl3Ucu8FDP/9XrpiF
         8ZHh5Wfnytw8EdgSKVl6BdH5t/wYZ5OqL2owfdaoQH3KjktGws8TtL/+Ux0WGvp74yyw
         seqQ==
X-Forwarded-Encrypted: i=1; AL+hErErTzb6GbeJTqN1E4t6JULnBd/26AKSPtDpyre75LUEO4fPR+Rx9C6rLzazuGVivxZNOypMwcMEoD+teDPwf1U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PM7aieG8fryMEB8RuwNzuix7fBLbAfJdB9BF6tpd21mDUxrKF
	PHE75BKu+Y+c449bteu+pWP1pta0WJdzOKC0papwL9/UI0AWn9k0kb79rLEZLnb9+eOWszpxZUl
	3pY074w==
X-Received: from pfbks11.prod.google.com ([2002:a05:6a00:4b8b:b0:8b5:fe4e:af1c])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:3902:b0:8a0:3685:23a5
 with SMTP id d2e1a72fcca58-8c87d51b345mr39782624b3a.53.1796172947468; Tue, 01
 Dec 2026 16:55:47 -0800 (PST)
Date: Tue, 1 Dec 2026 16:55:46 -0800
In-Reply-To: <DN4K1F1Z8M9L.25VB33PVA6VDO@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261114132200.113697-1-aaronlewis@google.com>
 <20261114132200.113697-6-aaronlewis@google.com> <DN4K1F1Z8M9L.25VB33PVA6VDO@google.com>
Message-ID: <aw9skqwkE_o8Z-Vc@seanjc-mac.roam.internal>
Subject: Re: [PATCH v4 5/5] vfio: selftests: Allow a size for vfio_dma_mapping_perf_test
From: Sean Christopherson <seanjc@google.com>
To: David Matlack <dmatlack@google.com>
Cc: Aaron Lewis <aaronlewis@google.com>, kvm@vger.kernel.org, alex@shazbot.org, 
	jgg@nvidia.com, Kees Cook <kees@kernel.org>, Andy Lutomirski <luto@amacapital.net>, 
	Will Drewry <wad@chromium.org>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Wed, Nov 25, 2026, David Matlack wrote:
> On Sat Nov 14, 2026 at 5:22 AM PST, Aaron Lewis wrote:
> > +/*
> > + * Parses "[0-9]+[kmgt]?".
> > + */
> > +static u64 parse_size(const char *size)
> 
> +Sean
> 
> This is a copy of parse_size() from KVM selftests
> (tools/testing/selftests/kvm/lib/test_util.c), which points to a broader
> problem: VFIO and KVM selftests keep growing duplicate copies of the
> same basic helpers. Besides parse_size(), this series adds
> timer_get()/timer_elapsed_ns(), which overlap with KVM's
> timespec_elapsed()/timespec_to_ns(), and VFIO selftests have their own
> VFIO_ASSERT*() macros that serve the same purpose as KVM's
> TEST_ASSERT().

I would say extract the common bits without {VFIO,TEST}_ASSERT(), and punt on
trying to converge the ASSERTS, at least for now.  People, myself included, are
very opinionated about the exact output for error messages, and there will
inevitably be cases where KVM asserts and provide more information than VFIO,
and vice versa.

If we want to make the guts of parse_size() common, it would be easy enough to
provide __parse_size() or whatever, and have it return success/failure so that
the caller an act accordingly.
