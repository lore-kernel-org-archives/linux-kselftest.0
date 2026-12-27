Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798378420;
	b=ZeOVvZboHpJYt0r6u6NIvYu35NRU/E75ZoBvGUiDRCoQXwGTaxNO0lf1GeG8IXa9XyJb
	 F+b/+6lZDEbVcl71SbFvKN8CpfneHoqt5ZCyRNHVnSXYKuKKzAlAtKs0LSiqlLnMe7rIW
	 DeCegbZZYUU0waP46rbPz3Rt+ZyC/14eU/vTgHom4+441sxBjsXbNNRdK6+paoL2SRf4m
	 UziogX2w9lVrnEglwMXhKx5RH0Qx7pMo/FKXsbzQiIuFD03Ysgfs1dhAt3X7D+ZSbZbb9
	 cIJXyGrdAAwL79iFmvnXRKKoa9X6rGGtL4aA8nJJYCA25G4ewWVs8gSpljFfTrZ5JpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798378420;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=X5WI3eIYETk6jnD4Ez/B75pf3r9aOyAfx1LIx0TsMOA=;
	b=QG/XiX7Oyxaf+fd3DOUp+tAtbMoOZPnB/lY0effsBrWdO1x9tOFnaMQddzTpBKHrEUcG
	 E+dQrSB2MmrJwHVMS/eSe5vbTtJSYbFX2I058P8s9AdnOVdXiQIz09brV3/0RNy8E6KJO
	 FJ0tNdKf5iPdfKYgI2ZkNHbr/2TjF32G9Vvuf+Rb0HtL4U/K1dcSt1aqbSw3kiTDwGuIF
	 oceCybuLPlAaKV5UNEiCFa2Q143XWqS0UgvLK/5mQH2T6prmshMZLnNQN3vZJjAl/ye/J
	 oVWDGy1k8fIHnpXNkLH2E4FjkLrKNU0kNmyVGlMIIVjTkQciTPGz1aUQEWW3tO+DcBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=pCp66QIR;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9BA1606A31F;
	Sun, 27 Dec 2026 13:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9BA1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=pCp66QIR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1798378417;
	bh=GER2tRLR6RIIhye0e2svYw5yamW3QbBm6oROk0HaJRs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=pCp66QIRXbo+rwSeJT9WiLn+OVyOgekiPeySW+RtfpkNF/mUTqJcnBoLurlX9OifK
	 B/kEqRKhI5+8BtZ0S/47O2qXGNUY3630YA+LE9SJdXXebRngz1R1Cjkf2YdeaS+WvW
	 6ocN2eeL/AuL+vqIBiOfp5VToHibPRwJDiSyZsP4=
Date: Sun, 27 Dec 2026 14:33:37 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: David Laight <david.laight.linux@gmail.com>
Cc: Danish Khateeb <danishkhateeb03@gmail.com>, Willy Tarreau <w@1wt.eu>, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] tools/nolibc: fix strtol() endptr when there are no
 digits
Message-ID: <09c0190d-8b7c-42ae-b355-f055bd69050f@message-id.t-8ch.de>
References: <20261224072826.255416-1-danishkhateeb03@gmail.com>
 <20261224110815.3d13a9fa@pumpkin>
 <20261224121351.2748-1-danishkhateeb03@gmail.com>
 <20261224150233.07b3d84d@pumpkin>
 <5351a421-0a06-473f-a97d-8466eccdeb15@message-id.t-8ch.de>
 <20261227123458.616728e1@pumpkin>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261227123458.616728e1@pumpkin>

On 2026-12-27 12:34:58+0000, David Laight wrote:
> On Sun, 27 Dec 2026 12:51:59 +0100
> Thomas Weißschuh <linux@weissschuh.net> wrote:
> 
> > > That will also solve the problem of printf("...\n") being converted to puts().  
> > 
> > Which problem specifically?
> 
> If that happens the code fails to link.
> IIRC the solution was to define 'standalone' - but that removes
> all the compile-time evaluation of the string functions.

You mean -ffreestanding?

The behavior for the behavior for string compile-time evaluation differs
significantly between compilers and their versions. We could punt
this decision to the user. Or when __STDC_HOSTED__ == 1, define the
puts() and friends as global functions.


Thomas
