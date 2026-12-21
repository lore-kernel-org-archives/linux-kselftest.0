Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797812267;
	b=XxRRH4X7R8OnPSzr+Lu5uH/s7WhqiYqNQ5700YfBOUjk5yHI2MrK+0sdl90l1p9NGDYh
	 VyjBh57yj3HDZk5Bgp7fc8pxl7TkE26moFHYkhvgM2ik3Z45pMoqdIrqH3DaKdu8cHmf9
	 eQ6TbKfAu56Obey8Lv1vRY5tWSRmWrXgGnNjO0vSCirvQIOD7LaBW/G4mU9jH/xfeXYU2
	 YhCzIrvQIQUXkFbnxHv+l2JsO5qXiWWwCzkMqVWPL5PTwmmISwJbXYWcJ8PMohxcp7q1F
	 PCYTcBlaGmKYSapuALk+oFx1OyEuwat5BABW9Ai3sI7GWWCRRMP3HbSG6xTYNOzEMDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=f/YI+/+aU69jwmFGNYE8iKZjHbhb7E78V3qKltDEseg=;
	b=2/IBQzV2AALQTzUYmJvm24gGdy3TG30Hnuv711ZW+31DBXAI1X1vELK24SvNefpXzHyg
	 xcAaWIfcrdN9qSg+6SdreEmErJl65uifrY9oAUzuZP66hwtG23eHE61NurLLpP4mH65mj
	 IiBH9+t7bUxfCpDCzHMuioBNvfckyYku9iEI4p5LXMWo/4Ee20hWsP4mbZwTMTLi1/QY8
	 HfJZNGckemFf8hRZRDEWJAiQryzehCTExJ6Ypdul2YRHwjzopnWFXiRUGxmB43oyXgG6z
	 502mEOEJJFRtdvc2gn4RE7TdixzWYpqTAY6nOu3Q6lwkP5ZMjkUAdGTWSHCgawEtvqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpNZhjtT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DBDE606A332
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 00:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DBDE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpNZhjtT
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-56076c6532dso10082061cf.0
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 16:17:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797812266; cv=none;
        d=google.com; s=arc-20260327;
        b=UzI36eCaXdr9gOkjuP1+0ETMCR9SELjELYPblvgVAYyz+y7z4X0A2zQtcl0o3Cp9/j
         Z5BCehanJ4PMUxA3RtS+GmmwUpvmSoJ7GLNxoyHQZnvuIv2qMHRbx8aSFU5XM7xdmKsV
         Y3NSbx0wWRajHxA7ThpbjAQF2ZyfjTLg58JKkl1dsmfFYEJ/GGOqFpULDMzPeRk6TX5l
         GC38LXUf6XFF7LbQOfxyoph4fSKHqGwaJCGyrCqpsEHbi234/MqgiFe9KxT1le5Igbxs
         ZqT3TGdtTWQ0QlvWrryJxa7wg7EtQnEnP4LsMueVdTBPLZhWqhMLofdaRudwK99Bj2aH
         1pnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f/YI+/+aU69jwmFGNYE8iKZjHbhb7E78V3qKltDEseg=;
        fh=oYU0E+AHBqDral9zBzEZEUajCkeQp7UKBHHTtHe8R8Y=;
        b=PYV4YxerH8FFuCwRPIFr5sBPN9aDE1To0LD2nT5IJ3e37r2koFPLfaoirBJ9f3npGh
         jDomDmEz7ZYa0F0YQ4OVVM4EISh6dBHuACEwi7AyqQQ1ccDPF0VoY+fj6bNVj74kPvch
         /Jx5/YhnoXWJ62ywphqRgE+oE5esaqGJp1dd9XDEZSGwfBa32cLVxAaWlXnIkGQG9WuN
         uvhf2/Ku5f3RdVVUKoi+q1hd6KY9rcrjOUPXZ1yaVd403b6sN7mODpGsbNVNCBGgWF/+
         fqU5HjaEXoC1gOJMlokbu2K+3V43/XTHOvKmF7oY8D4x3xJJuxYIyCxBl/D9kGJF1ZjJ
         ejeA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797812266; x=1798417066; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f/YI+/+aU69jwmFGNYE8iKZjHbhb7E78V3qKltDEseg=;
        b=UpNZhjtTsSsBLXqnUUamK6XITn+WpwCwqPdGhCLoObTGBztrl2WTNBmOA436I1Hpop
         zXUU8ft+z47RroJtS6E8qRc+oMevLhWsBdR1aTnZBIWl5Os/TbDOGMn3wJjR5f1oppyQ
         XINzszZhQWIQ6JDaSu1Ow4F9ZK/zgYAiT0S+mgCnDlqkZ9OnYtjnCb5Jj8eFDQVwJKw8
         GYGjBfYCIKA0BmSMfSr9SQpBX7bTREWS3Fpo3k4Yoa93IpFNCzVBLumwPJPWuSI0SKjV
         nndDjgHJj0SWs5uGmxqFY9T8meYJXXcpxoinCkEVmnqqfPhSSWiH3Vn1HnTDNIpuDXPZ
         87oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797812266; x=1798417066;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f/YI+/+aU69jwmFGNYE8iKZjHbhb7E78V3qKltDEseg=;
        b=oMJfkdqAuy1DAL9wA/L0G1UK6eu9Ci+2SSEwX6ZvWUgZq7P9jkFXSF2OAnS90R3Rl6
         v9E58HVRdHopkEv/6g0hGMGZG2rxgkTFjBDpuyJ9cM4PBXQCAy0jyAkKzWNWnyKC/SMy
         93H6poHDCII0iNtWm4PDIfXpwz/A3IQZiF3gxCcek1hQy6yT+8nGnJ+LKfM4POm0wg/S
         Fz3c8j4I9pr5bpAu5a6sXuSjz8jkjZS/rh8LQHvWSqGmDHZun7eMDhdpVqtUctxH/xau
         qaihuQ2N0vVhKBkutb3/rDzqanR26tdMY78S+UgaIbCP3dEf8ISBjZpbveF6lexvoZqV
         jSeA==
X-Forwarded-Encrypted: i=1; AL+hErF8gty6CB+4B6L2k7uhIdKfDkPGllE1K+Z8qG8qRcHPrRvnU7Ns2XxlPdtjoK5Y+7YOelp3bItU8HZGXHqfCb8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjeUt5ju3tgg8kD81Rq5P57KgwHMvhhM3/SipEQlTci2YX4eUq
	VjayZFrwaQhBR5YpsH2WSCo3CCx30OMiAoc/CeBKDwxCy6TJXPPyJp0vKXqKWVJRFGYS5IQXKMD
	kUbD8koxVy3ifFg7EEcFZ1aRea2/5vWY=
X-Gm-Gg: AZFdTZeXxHTUuixbzbg0Y3xdFjHENCXObyJkEg0K0rYeMXyymYEUSjq7okc9LdAaNL3
	aVYjJU9oAXoRdSDtHr5Sp9LVybdXk4KIBjRqEF0m489uMiMVd0q+0uXZSavkFJHH5cTTz6c8w+j
	IT7qSZbbHDbaaioINQfh6pLT2NA3NPEN0Ah6M5AUt6pI2L5Fm+H7mrUgi9wwA3848qzQtyHxnD0
	gNrRpsr6w2bu7NJG0ybj74RejNmRwhsw0ih4K9Wfnl2fVgPafraH7l57lArssjsfOJCANpIxDMK
	AWpScD7Qbr8ahr34+GWzMVXzXm8lTv27KWGF+YX/ugitE/GaOnGRpPGRxuikyyJCEPxgumrFil7
	Iiz5GwgKegi08syfTCIWcRss5NXMBNSOPQ694Ou/3mY5mq8SoeN9oboJYRHauPKMEOtVZ7g7j5F
	1yhOfG3Rveo4RwGsiywkm0E9I0d13xeBcOq7J0CNPvtWO9bJsz8P8FSvsO
X-Received: by 2002:ac8:5a48:0:b0:560:360d:203 with SMTP id
 d75a77b69052e-5606a51150cmr99635461cf.13.1797812266087; Sun, 20 Dec 2026
 16:17:46 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213211121.1036527-1-austin.linux@gmail.com> <20261219123920.03e7d343@kernel.org>
In-Reply-To: <20261219123920.03e7d343@kernel.org>
From: Austin Schuh <austin.linux@gmail.com>
Date: Sun, 20 Dec 2026 16:17:35 -0800
X-Gm-Features: Aa3M54rfYGDWyX6VRjPsf4a-jEABu1MSJU_pN8JFP_gtQMdvUKkCDPFqjj0oQaw
Message-ID: <CABsbf=Gb7D+13jYRTP3y323t=QNJ-AW8Cb58-awVoU9CvjU3fw@mail.gmail.com>
Subject: Re: [PATCH net 0/9] sctp: fix abandoned messages, late fragments and
 partial delivery
To: Jakub Kicinski <kuba@kernel.org>
Cc: Xin Long <lucien.xin@gmail.com>, 
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:39=E2=80=AFPM Jakub Kicinski <kuba@kernel.org> w=
rote:
>
> On Sun, 13 Dec 2026 13:11:12 -0800 Austin Schuh wrote:
> > This series fixes six problems in the SCTP data path, found while worki=
ng
> > on our userspace SCTP message bridge application, which uses PR-SCTP,
> > and adds selftests that reproduce each of them on an unmodified kernel.
>
> I'm going to assume without looking that at least one of the sashiko
> complaints is valid here since this is a v1

A couple were, for sure.  It took some time to process the results.
Everything should be addressed in v2 which I just sent out.  (I had
done a couple of rounds of local sashiko first and again before
sending v2 out, so it was close)
