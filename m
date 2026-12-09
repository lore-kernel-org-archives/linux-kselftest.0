Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809664;
	b=YH2IzY9fImzJ3gfHLm7XI63iELAW5EVK9RDN6xW635W6PufgTK/dAD/5imPnIOTRJuGJ
	 NZZ/7sGeiK7wxehX+Z2aM7Q90CkmfiQf5OtT2rSukrA8QPns4qiIKCfr8rRZNiTZMSpMh
	 6tXDVtLpEGbp97s9KqookQ0UyY3zsy/n6RdGM6LqxQ7wc1l5fdtZ59xxPy3zeG96HDuRf
	 sB+rQ7yTmQPCl+Ve5ogkyNoSs1+giAMX67qRQi9HkT1Epmg4mJmtAHJUGyQLXW76Garoi
	 m8vXfCkuVJN0nEMnOgN41WGNeTBoYUkiGIe6MzDf3z+73Qf4LnXwkeNK1cTX9YvRuZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809664;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=6ySAKuXgBzIt6qj9kBNL2M2tWrx5eaPVgLCTbAnu0TE=;
	b=K2dMQwRdVdhHNHN8gNP00oMCsYKh8xwz7kbHOnACQWNxiu+/LshvPtyTcm9zK9Y5mz6c
	 omTMCjwRFmRjEG/VYTS0nUU2Dy3ifRgZ4N/XGuLYQsQhOqcYEw+rm+Ge0RRgOI0KKfcqM
	 T3T5RqbmSJiOThRRFR0SSS1D4Q3Fma3EKJT/xu3TT/eGKZFheKdKG0o4ZypAX4RO3y3K/
	 flPpyH9Z7AKgwinNDXADK58Dp/ju9A6OaLA4hlxsvrTtNEo3GLANGDDJO7HSpbmqcMtLw
	 7VYdfy6DGvAN3ugeNvh5bw3A+xj++9AwhHf2FnJviewyFZ4Qe1JrouyMEbnhl+8wUsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=Mf9akniG;
	arc=none smtp.remote-ip=54.240.8.62
Received: from a8-62.smtp-out.amazonses.com (a8-62.smtp-out.amazonses.com [54.240.8.62])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7389606A31D
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 09:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7389606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=Mf9akniG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796809662;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=6ySAKuXgBzIt6qj9kBNL2M2tWrx5eaPVgLCTbAnu0TE=;
	b=Mf9akniG4N+1omB2/KZ1FixrsVA9235WllowTiYOlhKRP5v16ir6Yd+iZR4witk+
	oVwKrACTGz/5MfowI6c29juVG8z2Hl4LcBIcTQo+y4fkAy4+vT7i/dPKK2L52YBH+k7
	5brv06zvp0qfZdMnYBUjd4PHIukBt/PsMbhTXavA=
From: Customer Billing <support@mslogicmx.net>
To: linux-kselftest@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8D=E2=80=8D?=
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
Message-ID: <010001a25a33a033-687ae764-20fa-42db-8738-113918291701-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 09:47:42 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.62

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8D=E2=80=8C
