Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797256476;
	b=GkEfzeF/gkVEiPDUxjPyYLlJsAdF/CeHltcILAv++LfiwF+px/6UHjuBn3nYKTp2Goxh
	 bpK/+MDs/68d2Gn6UeUkJVGVVAGNioDeNxbveIPhLs/hooycT/3vdiChXXr9A4iBkblL7
	 6kT2mdJ4w0QtdGeb04jhyeEczV0u0d7q2g7o3EKw9hkKl6H08H30tWsEBwgvgMDM1rfQ6
	 8CrpYIWoRYVd0ehdk9R4M3OMrQ+3icegaFP0pCtctsOMAovZDQnv/EhBdTU+yKCylmR/O
	 eWHDuJ+sO6xVyE1GcVcAetAQm8eodLCXMJa7IqeMi+gjNvIOg+QFmUloSp6rqX/AwgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256476;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=JfFuu+Q4hf/a3bTd4qYuz6KOVRKm7NqTcuDei1DbuFA=;
	b=HX8mUeh5o1jYq4glEtDTa9kGV9sBmj8lz4KaDYZClpqKCNBfe9yoOsR4D0wztcL0BQ/P
	 ZwLir4SzOG+JlqX7TbyCNGTunSMVFb6UNB/7wlpBSzkB1FiyUD/5rX3pZW+bsmxTCPdI8
	 rbRO4BqeJA+7eCkMOPo0gNgMk/Q2zlzyMG9P0vfTcv8zLfA6xXpkSwtAEaqx3lMjNdcf5
	 S3FSyFctMK6ipEBDyBFsGtTUKEu8QWrzSVlN1AX2Xz5Fms7nmJXaHWqSerB6+9SBPlROU
	 CC1bqwUfAATOa8g70ZFEmvAjecK7ayMryOJ2nHU5KHQnJ5jTiPOXOjwIUNdlYnMuaQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VZ2A3bmW;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jyy7GWz2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1087606A339
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 13:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1087606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VZ2A3bmW;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jyy7GWz2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256474;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JfFuu+Q4hf/a3bTd4qYuz6KOVRKm7NqTcuDei1DbuFA=;
	b=VZ2A3bmWbIxL2Z4H/f3+Fv88JsbDsSWQr48JJ262sueTyg5WECLNQfBlVv7tLraAz1sWne
	RIPSCm0o1VmO7jbD8cPfHzh4tVqrqZheisJP8h5HkbTrzY9i6mTCUGP9cMPSRBAdsRb/fw
	DXHI18FC+k5j3hJTYeqPP6TGekGhxNA=
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-609-jhhTlzhgMqK9q6MEZ4q6xw-1; Mon, 14 Dec 2026 13:54:30 +0000
X-MC-Unique: jhhTlzhgMqK9q6MEZ4q6xw-1
X-Mimecast-MFC-AGG-ID: jhhTlzhgMqK9q6MEZ4q6xw_1797256470
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9212747f4a4so1766186d6.2
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 05:54:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797256470; cv=none;
        d=google.com; s=arc-20260327;
        b=p9rpmy3tgApIvaUlnn4jYFknHi3zJV9wW+VciSkuVD13JVcW2Du47gtDjsya1TuFpV
         STTotoV/euR7v/ANJYMsgGHQe+zlj5TU+UQmxIRzOPB4GiNffMFbCli85GmkU5nxX2Ny
         /A/5uzdsphSlCAYZNOBBrACa9wDDtBVjjLCkwehnt3+LxC3Bw3/mzGEruAz8V8EJffXM
         OWOUgS4/AXywPI1YfT8wg2Vs5LxUQMO1EYDW9KENa90paSIudslMLQ8MzFn748j9f+0v
         ryWxn60/unpOKx/arr05k27PpKq6I92VL+3D6P2akINfGEExdIsC8gWf5dzfJU5JSRCH
         xqEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JfFuu+Q4hf/a3bTd4qYuz6KOVRKm7NqTcuDei1DbuFA=;
        fh=Tro/4ENpkJfojYbw6NQPQPhb+ko3Ylmn+K3j+jj8ymE=;
        b=gl+Tmg1Z/0QIjshYiDb//S3qL6XKPZVKGzZK9vDyEfAlonv8Y4ZX5jiViY/c89vHya
         nrDRAYSxs4tYd06scN7Jg1+0n3089nb9PlcglGdgVbqs72faE9zsH9ODsz9Njg1arYqX
         3sn+aQaoKnZq3ffwXGj+v6660H7xigoHKHBkgvY51RCoOGFCNiMjdDqOXuGcFujWyMaA
         OrWb09sMm8bRZoIsqmb9VTMBl5bEkXDBIQdVo2GATfwljCMhLhFSjlK7CyyofW7zS0Ye
         5Jj0kRXUPOZCMFVEuPyv0+mLs9PKS/z+8gmKORDdtGSilr6uN4JVlZ80EKnEyVcdfRWQ
         9QHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797256470; x=1797861270; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JfFuu+Q4hf/a3bTd4qYuz6KOVRKm7NqTcuDei1DbuFA=;
        b=jyy7GWz2KQCFBNU0Bzsatj7UxL1oI2vSd3FIaHKCLK6jQ4PSlVgtthY3uQEpI5lYd2
         LXAZ3074kZlYs1XCD6hqSc4vniSaVyzKGeDJs9hAzbLaj3I9xuwJ0LvUTIYJj0QAd3Du
         HFod/yKNLInmK2GNIbBMr1u8CWfUpVXuShVmc1/kOYFArlN0vXn9PCPixiiUXSneJZ6g
         9DOnCFQtnFwSlNnHGr/+IuR75BooNwlSoz2BhsJeGY6v9oYQvNOGGMyoSC012THUF04C
         oAGt5BT/BDPKFSJrRcBskBr26+LcZbNC+8CreHLYC3ycrSI0UAPid+pUg7EHT8zp/cp3
         Gf4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256470; x=1797861270;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JfFuu+Q4hf/a3bTd4qYuz6KOVRKm7NqTcuDei1DbuFA=;
        b=FYUkpiIbBQaMZj8I++f/cTSer0lczHe5nCG+26uy3x2ZOPHXgRZ91zunltbDXHB0xJ
         e/4ptI5w7pzmSw6mjgEDw2fj4HuCQBSSl09CIYwFTM4UESQB/W2LGMYTn/P7dKVm/+rr
         P2lh2QDE540FZVeaCx+xiZSmr71H0oxKH2uW4xnYjoVeiazj2fl78FKs+WRqulDP+DSn
         pVZf+H2eNixvNYRYM6TBL93bM1KUpUHI/WeZMrpx4qwcg5V9EMpkaFjPwV9z8tEgrO6S
         Qk3Grg1cESAaylriav3xvCd5sXWRSlrHvL/ykignq0VZ+AKsCtw0N1tcDHO9qjShhlC7
         4vJg==
X-Forwarded-Encrypted: i=1; AL+hErGhZ/eJtQaNxSLKNXTaqki0fQHLgNJVwwbBB9IVmNtqIIfXt2rpAknEsrZIw0HznU1WFuEPpfmFFiL/SgkvKME=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5Sbqa9ZMTOJGZO04eN0FaPwII4/Z/dR/aVdjl31eBNliAko4n
	w/z0WOTTfybFSUi53MES9URnvnrIwoVpA4jLJJ1RNy5+lmpa0RfQFmXPPtjDHEYrIEMz7cuRAhs
	YWiZfX6zBUnrr5pPth1Y0/eaTabBV6mTfUXJTJPVuH2QNkjsutIw9akN7nmsPJ+lpSd4uwvmuea
	5TfKNWsyd0YnnLGwMe4ODESqfN9gkmZVrmJiUlTslbjtVBHboGryLNeYs=
X-Gm-Gg: AZFdTZfhlaEJmKWkOwY/31/eLRwgG86pXatvzy46GaraL6g8I9JlpRoSH78ZbYW4A/9
	0HkdCUTI1aioJi07Zu6Whxv4TK5aJHHMlY9MPQzBOFh362X/HqKwJeF+55fmnIMnJugauZ/oS2/
	PnZ1eAkKY9wHllmB0T1IJYqAtfQMqPHB/l5AKIqzLbEDrM5esDfXkhmyYb
X-Received: by 2002:a05:6214:27ea:b0:921:223a:fb7c with SMTP id 6a1803df08f44-923f3b76336mr211462226d6.0.1797256470050;
        Mon, 14 Dec 2026 05:54:30 -0800 (PST)
X-Received: by 2002:a05:6214:27ea:b0:921:223a:fb7c with SMTP id
 6a1803df08f44-923f3b76336mr211461686d6.0.1797256469535; Mon, 14 Dec 2026
 05:54:29 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211170758.91995-1-sstamou@redhat.com> <ax9Q7k5wct7X77wY@fedora>
In-Reply-To: <ax9Q7k5wct7X77wY@fedora>
From: Stella Stamou <sstamou@redhat.com>
Date: Mon, 14 Dec 2026 14:54:18 +0100
X-Gm-Features: Aa3M54o6R9nWFaXLrBu06rZEq5xQnIVURG5czJzqoASGxPosQbq933oyrI9k1n8
Message-ID: <CANf_8NFWDRGfnOWAKoAyAQGWk0Qnc8xhjCvDAPK--MSP=q0c6g@mail.gmail.com>
Subject: Re: [PATCH net-next] selftests: net: nat6to4.sh: clean up network
 namespace on exit
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, shuah@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Thank you for your review. I will update the patch to clean up the
namespace inside an EXIT trap. This should preserve the test's exit
status.

Best regards,
Stella


On Mon, Dec 14, 2026 at 3:15=E2=80=AFAM Hangbin Liu <hangbin.liu@linux.dev>=
 wrote:
>
> Hi Stella,
> On Fri, Dec 11, 2026 at 06:07:58PM +0100, Stella Stamou wrote:
> > tools/testing/selftests/net/nat6to4.sh does not clean up the
> > created namespace on exit. This was verified by executing:
> >
> > ip netns list
> > ./nat6to4.sh
> > ip netns list
> >
> > Fix this by adding:
> > ip netns delete "${NS}"
> > at the end of the script.
> >
> > Signed-off-by: Stella Stamou <sstamou@redhat.com>
> > ---
> >  tools/testing/selftests/net/nat6to4.sh | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/tools/testing/selftests/net/nat6to4.sh b/tools/testing/sel=
ftests/net/nat6to4.sh
> > index 0ee859b622a4..e0e10a8a7e42 100755
> > --- a/tools/testing/selftests/net/nat6to4.sh
> > +++ b/tools/testing/selftests/net/nat6to4.sh
> > @@ -13,3 +13,5 @@ tc -n "${NS}" filter add dev lo ingress prio 4 protoc=
ol ip \
> >
> >  ip netns exec "${NS}" \
> >     bash -c 'echo 01234567890123456789012345678901234567890123456789012=
3456789012345678901234567890123456789012345678901234567890123456789abc | so=
cat - UDP4-DATAGRAM:224.1.0.1:6666,ip-multicast-loop=3D1'
> > +
> > +ip netns delete "${NS}"
> > --
> > 2.56.1
> >
>
> With this cleanup, the test return value will be overwritten.
>
> Thanks
> Hangbin
>
