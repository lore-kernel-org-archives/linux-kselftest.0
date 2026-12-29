Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798512915;
	b=1ptkIOD9ltJavJ9WBOe+Z30oxYvaE0z9TR3SLzMXgn3qH+fnZmC6Ksq3C7l2LPDreVq6
	 weFqOCXy5vqhqcgaAQUL7pRONtdM47Mpr7z6prCTYKyv6ya3oWktCQP7h5x4m5zUnqiwn
	 yzfb5oBnoEmmDCx8wl063eE/nXJDrISkjJbrv+0ogH6AFQZ7lBYX6miUl2Lo+WhmsdID8
	 rd9J4SEGYf9g8D/eH4tVLeE6kuy+rtnegq22pIYMjZ3auiMlBFxunU2yafNQ40XAaKQSI
	 1YywDux5wDzA/au/1puGC6PqKagR5Fazdxy6Xx+0LXXJ5UCyyZ9QY7dsMZy7XF6m9Fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=vlGtkmquE36MOwC+zbNCPZJ/+Ue7SyOwRG2KceTtIis=;
	b=Pch1B0Jo7rKfUhLWVo3ip7S4YHkiefGS6UvkOpNdz41yob/KOHzSCVThJYXOSv/J314I
	 Av2a9JRK3cpD6YB2zKFSnSBgjcza0o6tYfKCKVVM4rAbfwkytTKxD/bJgEiHJuagaOQ//
	 NiWs1hopWL6ZyjYECOsDz7KEp/nfSZOPbQMTgXfByi63ZOfuMoFVTg9BVfMDWZSLBXthp
	 n/WngM5FVbGlaobL3s9VvEIuy1xN9YIQk6qEyCcum1QjziQm7Bp7c4Ftz9mrlvrgg0Ztf
	 s8V7yPOePTJDioVp63Wbv7Wf/jZO1P2mhRXmGoo2+Zm2ghkhvuQk0CiWhYRzAXYeprw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=CKbxVQ13;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.45
Received: from mail-vs1-f45.google.com (mail-vs1-f45.google.com [209.85.217.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC92606A31F
	for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 02:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC92606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=CKbxVQ13
Received: by mail-vs1-f45.google.com with SMTP id ada2fe7eead31-7db135ccd09so3060869137.1
        for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 18:55:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798512914; cv=none;
        d=google.com; s=arc-20260327;
        b=CMCj4/tocO7vmhugHxDwv8sJveiAb//mCmn2zgv+qrUlwPRUhuatrzqfv378p14k7k
         nNMStyGDyDXHDm86jakX0ahZyVXdAG+mOog/EQxYsmSjCnhCUA9XP0mQAL214OB33w9A
         /KOA8nzCqFpxdZJR0sLQ3X8eP4WiZ2CYwMMr81CSLKuCqz110xLGVQjJjHymAvhRx+Vv
         oXhuS5zGlg5mL51+vO/4mD6Q+N08mEI/P050jip5hQrnawBX4+0O90o47lWHfyJ3pEgl
         X10SpSL36fUqbZA7fw+y2gRulWDT4lrRYdLo9p7qwjP8Qm/dIfcVDTzX4C+ShJF+Xj24
         tiPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=vlGtkmquE36MOwC+zbNCPZJ/+Ue7SyOwRG2KceTtIis=;
        fh=SJf032MphVXZNdc53ZTovt+LPw2yG8N0fl6zQzjO+Js=;
        b=rcbot5RVwTsdOMIifxXAtuVhJlv2AxfM8VJcFhc+Nn432R0ocQjS5jrF8XQOeQzQ7H
         x6fONrzzwOIZ78+9PEHW4lIMGTgrX305OWMSmGslX/uQuffUqSOlQqEMCuk6J8X/LiF9
         FDpwpdlClFSUXMfOIdukir3QwOlDAKIxq+lzDpTdDbqEIPpjD/OW7PHMiUCtUNmj1I09
         rp+Ipq5JqBlMcCZdxuDvmLZrFsBXDQcskTfb1Z1MEOwy6UFVOfujRlUpPnxLGsGvw7O6
         P7/qB5pmrCO7f9zutzHemb39D84DEoGzO/VVsd3gGvgRQb8hp/nXcVghSuKsvemiu/yy
         rliw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1798512914; x=1799117714; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vlGtkmquE36MOwC+zbNCPZJ/+Ue7SyOwRG2KceTtIis=;
        b=CKbxVQ13RIJOgfhmoL3dsflOYWlncLGgF1HqlMLCnt2JpjESHrqZ+spQRtun0xRwtX
         Uif95MzWbUpWFJlEYEt2mEnPzgYmickLBfKmsYXvB2v34YIgjay4+QcEBja/CoV+ecau
         LyrhxLPEjMM2nqUNtRqJQ0URXRChehFM1mVgI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798512914; x=1799117714;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vlGtkmquE36MOwC+zbNCPZJ/+Ue7SyOwRG2KceTtIis=;
        b=HpdsXsrv8P8Aj0K372Tmiyu0+rjKwbgDj7063IB3vn2Qg2Km1X/zwSgVQjo9Ua3lti
         KWyPe/aAozBwpnimRWou0Qfp6AExR88YBmWUdi7Z7+WNByaf54VL8HnH/yMzZXBYCM37
         Kb4wEeNkSvB5upRBmM/BNFqCZS68hGYM530ybfAnkEQL9FKtj6CBM8NtsroI3ylALMAx
         G8lGRLjJtpAxLcafXMjds5AcSRYkDkEquWqvdAqpXZuH2mMKnSVMCx7kCuZ60CdQv/Zk
         XZEQoFE08o3i1SpLVXxMYDB++/mbjsO+6I98O5cjpdvKL4JwW6hDN+TsXIBrCypL3c5c
         /gBg==
X-Forwarded-Encrypted: i=1; AL+hErEuY3aJAzyCT4oARL1aUZjzpRvIkUfJBhc3CDwshu8dkRcNTb8Y4wy3PUAJ9TsvcRv6fwuTq2UNi2BgR9JvrMs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcERkpCOHEAnoo8/QEBvwWwvgxoRJgPA07vqrayGNLHt/7Xxp0
	Lq9KnhLoLg8DbBFeMIfU+Y1ipXgsqSKdmLFvniUAysfi7Q39Y83VZpBsOkpFWe3zqevhjo1LJyi
	it0U/hbttE7OmDSVbBxvqpcs4n0ze0ZSfI9TaEDeNHw==
X-Gm-Gg: AZFdTZd7/oT4ew/B4sjC5/+/31RpRWeaSuYAfMmaKmYeMvbnPiOoSt15wUDzW2raVZx
	iaPmfO252bsRJElDs4Orwew5tZs2E+NTTvAE92Rzi2/wrwNYOhplNJ5Z3SR/9RLN6hwgdCVgLsF
	9Pi/uMtXJfVBJm/uJSkx0/BW3+6aqj7MIuDoh8w/mVLkyXNLI3g4AswZM7gnEkhMQetgtvoTvf3
	RZ5Me+YVcJvfH6sutJAPDcQGWrwoSz52dnzctLvOy0O89RjCaFOCszRrNavaqPA5fs3QseE3m+o
	F+j3wMYSfyVxWP/O6Q3WVdMnkSMjQD+wCe+dtov9QWWij07oXGW1SOIgGYgPhRHgxN+2PLtg1h5
	UIrfK0lVmvupeR4KPOQKP9VZEf9/XAadnD5Ba5zBJHH2dv+jEhPIsOVaiASwIe0jfYlyhYCs70d
	/Ef7qmtujkQVO+Ka89n7U1ExZzmg/COh+4mfazDnxQ2T7aLgJ2MdkzDd6mR8AHmYwr9L0eh9Pj+
	xLVTZEEQwc0ccAvCPNBeiE8V/4laSjAkPvyUFNSQ5+QcCj73koywpy21A==
X-Received: by 2002:a05:6102:2920:b0:7d2:8999:7393 with SMTP id
 ada2fe7eead31-7ddbfe5310amr7257979137.2.1798512913819; Mon, 28 Dec 2026
 18:55:13 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 21:55:12 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 21:55:01 -0500
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 21:54:38 -0500
In-Reply-To: <179850678599.2435140.9169087005220362230@kernel.org>
References: <20261225-tls-peek-rmem-v11-v11-1-f2f0400f0f54@certik.com> <179850678599.2435140.9169087005220362230@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Mon, 28 Dec 2026 21:55:12 -0500
X-Gm-Features: Aa3M54rLNBSZx92ZHg1yMyho7Lovioo90hFAeiUrFmiNFrPm0JpkrX9xAq_NByw
Message-ID: <CAFaZ9epCK==Rfi0vj8qQkQBBq=qRczZUt-RjK1OQuhubxdH-fw@mail.gmail.com>
Subject: Re: [PATCH net v11] tls: charge decrypted records held on rx_list to
 the socket
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org, 
	sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, ncardwell@google.com, 
	kuniyu@google.com, vakul.garg@nxp.com, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, matttbe@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Dec 2026 01:13:05 +0000 netdev-bot+sashiko@kernel.org wrote:
> Sashiko AI review found 16 potential issue(s) to consider.

I checked these against the source and the three High ones are real.
The limit can end a blocking peek early or leave it asleep behind a
closed window, and peek_and_splice should fail with 64K pages.

Fixing all that means more code than this leak is worth, so I'm
withdrawing v11.

pw-bot: cr

Thanks,
Dickson
