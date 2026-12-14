Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797272939;
	b=fenQvyLYQff6XRYtcXe1D666FS/oDDwGN91EjfW0BHI1lES+AUX/d7I5IKp2ZDZpGTvn
	 TcjKOTE3E6IeE55nN2S2Ek4EJS9rONXsqopke/NZwv9y5rqfAV8oHYu74SsBOIzLEATL8
	 BWm7tVDPXEJ2ElSPbE4sJWP2BOB9Vjji6dsrkegCq5hcOT54pS92YslDB6YxH/vmw4N1B
	 4qDpyAHlwVlcR/D7Nag03pyzKhqsQEqGJhpsA8FVlBnMEAKX3IXc92k7l+aPwGJmtQMNq
	 Ici4bsvsNLobysdCOOWwgtEsqudcsu01cYDqL6OqZhHLpMjgvhkbczJamtrmys38Zqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TJOqVvjuLzPcZa2fV/Tp1j3uzpDp0VK90ItN3wO1oHY=;
	b=I70na8QDsj3xw5F4SPi9fbSHJbGnmNDr/k2XWplTvAN+JCGJCqESzDY8WfAFWwGISK6S
	 KrMXfLw3ezU01pFDelpKKBfV8jYdNcfYt9kfKkTa0khdquRA0KBL6199oaR7xwtYa9p0F
	 YZx9rPfBRc1DTZ3ssmU5b4UXLBmkxAJnWm41pO12GQ4NcD7U1CjbcTlFO9o4hiyFRpoHv
	 CQioWLlqCwNNArze+ZkoRcT4Ci9qsPJZhqJIDiq0dVXXL3a5KxNW9gPJdMXFkTON0fRuk
	 p8dtp/pKB+ONa+FFws5uI1/9xpvTSVpS8ZVyrUOGFcoNyXJbbyN+6YLBUNvLDKOj3Iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hE0xRDCH;
	arc=fail smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C273606A322
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 18:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C273606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hE0xRDCH
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55ceef2408so517980066b.3
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 10:28:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272938; cv=none;
        d=google.com; s=arc-20260327;
        b=OYiVsV6cMYWqg70I5Uc++H9Ufv1+PqxexfVkqBvWU+Nb3AAX49dAA0WCXi2Ipq+MgV
         0yugKO3yOHo6zctfDU7PmJtz8b8NgYPyr+EA8Oj3Ro6Y/5hIIik+ZEQEVeMWcMKELluf
         tzw2edQfWoaavTrTRKUdMU/4gg4jh8+i8kWjyGLUO3b3USvzlGdIFHErxuMfTva45A/q
         48aDWfQH5XN5as/1EAipshX92QjN6hoHHbR1DFkI7GCBVQ01ElSl4Rzx8fA9PIGV9CXu
         qoiASNA5/rocFjv2MtfSODd89T6cTAhdbn1ZYI0YPfHJ8z9O5AB4djnFZx2p27nnRAFA
         PROg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TJOqVvjuLzPcZa2fV/Tp1j3uzpDp0VK90ItN3wO1oHY=;
        fh=qSkpv7BjQl3rmOeme1WMJaYNAETFFEj2rIwnPcmdH6w=;
        b=kzhP9pyQSYSj5F1q3DrB82179AuivDJ1i+UyZ6wZ+MR6hmjLKUPKEDF27+m8oncPgW
         DUIgpZAUtaFBckpZS73pEkRquB0LnTjN8HxSPL3oyo6W93rK/vZ565PeW4bdO6jLx6xT
         f8ZGZIbrc4gGcOy1GEId3elY3Aovh5528Ygjdfk06lxWlK0lbBNV4IXw8sPCoSqCM5fG
         LA5kitPY24YMK5bOeuIUKQi7gjuDERYUiQh0qmoAGc88YYcCPvJLsRFJZNaRUJBk/JHV
         3j4eX3rdxvHsCcKHUupY/W2Q+6nhoFwv7U/55JZaHjpFx7jJTzjChFIDRGICqAfA4x/t
         gBCw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272938; x=1797877738; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TJOqVvjuLzPcZa2fV/Tp1j3uzpDp0VK90ItN3wO1oHY=;
        b=hE0xRDCHSm8IPKGByXwT2vXgx5X0eE0Ch4PdklN3ZEvJCjEmzsINOEib3W3a03eAu5
         hN5hxqmqc2iVH3dDKTe6rdM7s4yEJ98cODvSR226m76wcNwaDKLs67lbEmnYou81Dou2
         6FrPqEKTCr2VYPSl1ExvVTNrcVzzcKJQNF1kldmnfWkIbcHGTPb38JQht3HStlLeV/nt
         rjjT8oqA3tNj1+bCOSttDVJJIua3JjViOvqA+HFSPN5S69RTi2u+VJD9fQo9rElRO8+t
         AnI6iCzqHE3hweJBefxtDcPsX9+UPM57Ski/XOVf/qWfnbc860KBOJk5VXEDizhucnn9
         Cs9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272938; x=1797877738;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJOqVvjuLzPcZa2fV/Tp1j3uzpDp0VK90ItN3wO1oHY=;
        b=QzW49/F0Q1gML6Zqj9M1O5kRcjtRCYpIPnB8v5AKBM4euYpOew1kmM9LudJC33quXj
         XzH52BpY0U1BOgChlkQV/c/kVEp2gcy4CNoQiyxCwVi9b01rUU0rML8Kr5/ac4BRhWWY
         ji60D3zOsHYVFXZe/T3lVypmsSKupJxZk2EfSHGWx3z2cmq9Bs1pSGSqJcm2hlXXNbnQ
         mYmis6gIXfPAHO3SXwKeZhSIFaPBbhrqb/Qmcb5lxyaatuMi10clDDk5D7/nc6psqCbd
         /kdP2RmphrQmCkgZObSNI/BxF1fAwsI/fr6vftPZLTreV474/+pBkb2HQuAJ8jOzipp6
         Q/iw==
X-Forwarded-Encrypted: i=1; AL+hErHGtGoXjWgpDiIcy7LuZZhRkuuCBZj/Y3UK4t8YtkaAIBhgpNPLJo0skLYHH9mzHHeTlN9XwMlt5N9QPgPF0Sc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUAxRI1BUuadRj9GNhmYggirhCWm2HurHNq+BDdSKPKn31k/bv
	oz/Hpqs7H1wVuAlfCV02iheiC3Z0dI4z5i21Kj3i/c7C+qarsgck5jj58FnU+V9sLasCgpmfHiU
	UiBpWdwfCADC8iwoyPdBBLyhR+l0N1ep6zSZ/cXpC
X-Gm-Gg: AZFdTZduP8LGpErhiPHcOX/ctnsIwTdJtb+ssMUiZaq1EGv5CyZEz4kW27TCXSMcygg
	bFed2k1nca7/HC6e/XPluX6Su22jgaWuiIUmXoOJ4M1PePaRCGfVgqYdShbOX1TndOMmtAi/ulz
	UDvUbpOstjW8QERWxGJjZClysgZi922oHKJAKCbiFR3mu41ivy7QTHYtEuNNpVN3ouEJ7ILN1cx
	+rcVjpdQgTR4zqckNkvacZgGsjrfoQpyzgOec6bc5/S+JdJ9q/sOt767/wkhiboebu/Je599Vez
	lL9zyquwFPp0qJxHbf3g+hZHnUKHy9NNZF4WvMAKNxyYjCkxyxYNFepvGYepo07SEyyVlGob0ax
	kRyV38q58nEtK4emWShcD/IgePkQ9dN42wEiEdfDgKe5NoYZVQgsmQefq13J01f/m5mKhryQSHz
	C1JtOp
X-Received: by 2002:a17:907:3f88:b0:c50:d92b:783b with SMTP id
 a640c23a62f3a-c55f3a7bc76mr475532666b.10.1797272937197; Mon, 14 Dec 2026
 10:28:57 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202003955.3607156-1-dmatlack@google.com> <20261202003955.3607156-2-dmatlack@google.com>
 <aw_GRSQ9qoLhShG4@infradead.org> <DNAF5ARP5PDX.U9IPGTUI5XB0@google.com>
 <axEgAvVcYmO606II@infradead.org> <2vxzzeumtyul.fsf@kernel.org>
 <axwgO_o0CmKt5Tiu@infradead.org> <DNJPQ74VOIOM.3VGBB69O3MLUS@kernel.org>
In-Reply-To: <DNJPQ74VOIOM.3VGBB69O3MLUS@kernel.org>
From: David Matlack <dmatlack@google.com>
Date: Mon, 14 Dec 2026 10:28:30 -0800
X-Gm-Features: Aa3M54q45W1dsi0-iASfzYqN6WFKiK1NoYHmL3F3E5fXVJKUMoIozjxARgrSlcs
Message-ID: <CALzav=cYKs3_zBTMnWJrsFLhP_uXJGhYbTL7wuj_Ls=mTZtudA@mail.gmail.com>
Subject: Re: [PATCH 01/18] liveupdate: Export symbols needed by modules
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>, Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@nvidia.com>, 
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>, kexec <kexec-bounces@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 7:33=E2=80=AFAM Pasha Tatashin <tatashin@kernel.org=
> wrote:
>
> On Fri Dec 11, 2026 at 11:09 AM EST, Christoph Hellwig wrote:
> > On Thu, Dec 03, 2026 at 10:58:26AM +0000, Pratyush Yadav wrote:
> >> >> it, since that's how drivers like vfio-pci are expected to preserve
> >> >
> >> > The main concert is adding it without a real user, which is a comple=
te
> >> > no-go.  But even with a user like vfio-pci (which should have been p=
art
> >> > of the series) this looks dangerous enough to not be exported global=
ly.
> >>
> >> Why do you say it is dangerous? What's so bad with modules being able =
to
> >> register with live update?
> >
> > That you can now persist arbitrary state for every piece of loadable
> > code.  This includes every bit of malware.
>
> As David said, dropping this export from this selftest series and
> landing it together with users vfio-pci or iommufd makes sense to me.

Based on your reply on patch 7 and our discussion at the Live Update
bi-weekly meeting, I will keep this patch in v2.

In v2 I have added a note to the patch under the --- that explains
this patch is also needed by iommufd and vfio-pci with links to their
series so that reviewers have the full context.
