Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068312;
	b=U8Wko1o0PnQBdEm8Vu46sBbgjnkJik31jfhGE9FNcxZXffiMalQXQr041ewH8vvJPfCm
	 S1tixn7hV1nESM8g+ToyrWB7n1NjGASKnwaOeEqS7PuZjWHILVNAcx6F2xct3rs4NT21X
	 Pugc4FScrCEUqGF4T7pahqKGdPCS3VX4kriX40unxgnzCcJaOHswCyFUAjqKBKs0XgbzI
	 CfBX/D1kceC8e5VzowScuob300GlsylS7S7KGgCtHw62SfhNpCFWxY8pWmwkI2zuzdaek
	 EmAkIEiM1sXo+jfQdLA1lSKP3nFJrYk3Dv5sI09GjFBCxDKYNg/Cb9+I24y1AVAAl2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068312;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=pu1gQUzHxsM65ISl74gQnFLCWPu+nKHacYWPFyW8Lrc=;
	b=ntPvamU6FJAfzs0jViQ7TQnqBGF2BaJEycQw/DjhbS7+hKYHXWqZz+py3LTRnAB2Bsp+
	 1QiJGk6n200lbkltf0USG1FYEhWTckgQbkbB4DnVPPIko62YypucZQrv5R5YDZ/okUfbl
	 5p5xkn4ozZM63qcYLg1IQJBckTWfbKTisgi1cdkE605HLzkfcs7by//Z2ssuw9bt4mHdp
	 pLBY7li2KLROlkKL5qwgJJwJOjDfW9y6PBQ08oE9UAAwgbQceQWEUfBeZ1c1mmf3Uib6o
	 dwW1VXU73b+86q0EsDzm+eQxFbJbNPXOQMm6QFVtXw1R1sblYIqvn1v2T+wo9Laikgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=F70OlDPL;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F93606A320
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 19:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95F93606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=F70OlDPL
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-cdb9f760337so5796558a12.0
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 11:51:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068311; x=1796673111;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pu1gQUzHxsM65ISl74gQnFLCWPu+nKHacYWPFyW8Lrc=;
        b=grX0xk4CVZWf5TmHk1kjcAxJdg8wRoATRYvYFJV/0XnOb/SnfcQwJWEmi380r0rfW3
         AltPrYFEL7c9m+wvkOLh4F2Le4O0fitey+ZOTyARyNqBH+ZdPIheZ4bU+1sERetH1Ckf
         zsYBgnbEwRLuaezWwwKIB3yhRq16hvWc2lkpPvkHwih00DU3Fw5oip2ucLctJrwHFNfl
         z95hy/bUuWJCCR/E4KcSnkPCAnkE5WUBWCR5ZHQzMDP5oPLZWI4Y7Ge9rXh8yZM6iRtU
         i3tb8BeHk51RZvs1xUWjFi/hl31Ft1GQcHi6QNGI0KEvU+/Ih5S1yUzppbMfwOoOu+jl
         KtMg==
X-Forwarded-Encrypted: i=1; AL+hErGrwLxCyFjd+k9ShiURzRpkHXMgUuhjUFO7YA3h2hyOr1RiUl5Zc/q3+fYoklq+zMcFINeGd4hlph7GgZNuLD8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Eg7KPENjECkDHArAoiBqxCZasPIQhZgI/MTtSFW+4moqAP4/U
	KMf7EB1eiZ2lHGG4TmYqZcdEeZDncUDOxT+THH41j8FLhKMXqa6rxIvCFOOpLsZOCCYOM8Ndzm6
	Me9qz0N8t+Vj5MchHxy87fN/8CCXRhMHY+GFb/z0o5EmUCjzT4hwy/xSbEBwNjO/5Kd/5GjopNO
	xX18e5T8v8Xmp1DwV7Ko5Ejl2Qqh3Ceg2wZtkaXuU8m3BjqFseNqqNjJCjMb2+KGfJgIRutIu73
	EWp5zq7Dcp9WW5hdcka
X-Gm-Gg: AZFdTZdx2+1V/DNLrJvJAVgzvaAR/n04kbEOa0ynjJbgQX6pNDrg97ljMkF6EbXWPlX
	seQI+uTqq7gS9b1/MMHW6Ts4Lz57vPunc1PylMovxrS+yw2JLD9HeJp9axl4SKYgFE3VDFZdNUb
	ODeu+qtQkOGBsieIOlCB3XsUASMKwgp41wPjhwOg7SDwUp3ptqYkC+i628nAsYbhSjWT3GftKcD
	bJcPcK0lkOi0wdHOk34oFwwJgvlD98WxAa9eiq0PKlVrAw3U+lzNwdCsK5oX1t7GaOY8SZiRaXR
	LCqGmYuFif884yeZfE6bBhJrFLSO4n/zzFS0YHoWBC9VZt0C8Y1zkzx/31IcABpoDlZeQWXzFbD
	Uk60LtBSFPvhZkFPi/9vPaoijbqa+aEYtyzGyqkmG6B2cokYp8Bah0BZIVH+6GVNywkZw4N2Cga
	RFCSrlo1hSNCjpAgJy40eWj/pqcEsstnAbxog=
X-Received: by 2002:a17:90b:3e81:b0:3a8:337d:228a with SMTP id 98e67ed59e1d1-3b41c7bc57cmr22827994a91.6.1796068310697;
        Mon, 30 Nov 2026 11:51:50 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ac86baasm21827791a91.1.2026.11.30.11.51.50
        for <linux-kselftest@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 11:51:50 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-lf1-f69.google.com with SMTP id 2adb3069b0e04-5c161813a6fso3909881e87.3
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 11:51:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796068308; x=1796673108; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pu1gQUzHxsM65ISl74gQnFLCWPu+nKHacYWPFyW8Lrc=;
        b=F70OlDPLcYmGZVK6EPgJ2JX7ZxWYrgr7UcNQx0ZOjiNRgWi989UkWEhz8t5aAJJWRT
         ia1xGzY5lo588w0470qZtUKHEcQAQhjkQ0FLVYlAVmpz7BVemBfZYFCb0ZjuyLJYGXBG
         McT8LKhiDGgaNpQd2hqH0sKzAC3uuQ7+P9DwU=
X-Forwarded-Encrypted: i=1; AL+hErGoe6W6H/WmNSpoq1FWNtm5ByFNpcPCNZLWXds/eRgDqmz60UNQOzaAoCAlYwTVxHj1YN+hGiyoZ69IXj20+10=@vger.kernel.org
X-Received: by 2002:a05:6512:3baa:b0:5c0:169:2787 with SMTP id 2adb3069b0e04-5c1bc806f97mr10270167e87.14.1796068308445;
        Mon, 30 Nov 2026 11:51:48 -0800 (PST)
X-Received: by 2002:a05:6512:3baa:b0:5c0:169:2787 with SMTP id
 2adb3069b0e04-5c1bc806f97mr10270149e87.14.1796068307994; Mon, 30 Nov 2026
 11:51:47 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127152730.99319-1-dwmw2@infradead.org> <20261127152730.99319-3-dwmw2@infradead.org>
 <CABQX2QOCgjK6iBWhetqYELxecJVERUp9=2k3aCeXeH4e+2QcCA@mail.gmail.com> <f8048aeb500567332c8b434bc695996eca764dc9.camel@infradead.org>
In-Reply-To: <f8048aeb500567332c8b434bc695996eca764dc9.camel@infradead.org>
From: Zack Rusin <zack.rusin@broadcom.com>
Date: Mon, 30 Nov 2026 14:51:35 -0500
X-Gm-Features: Aa3M54oGO3Viar70BzIpiaR74F-bM1DiCTYwHcSc9jhw41TZLAJ-QEQbX8Zo5mE
Message-ID: <CABQX2QPxMBJ6jT6t+sWOZCyia-fNaBf2YnEubr_=x97QCo6ngQ@mail.gmail.com>
Subject: Re: [PATCH v3 02/15] KVM: Define what completing an exit does with
 its instruction
To: David Woodhouse <dwmw2@infradead.org>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-hyperv@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, Paolo Bonzini <pbonzini@redhat.com>, 
	Sean Christopherson <seanjc@google.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Marcelo Tosatti <mtosatti@redhat.com>, Joerg Roedel <joro@8bytes.org>, 
	Tom Lendacky <thomas.lendacky@amd.com>, 
	James Bottomley <James.Bottomley@hansenpartnership.com>, 
	Thara Gopinath <tgopinath@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Michael Kelley <mhklinux@outlook.com>, Nicolas Saenz Julienne <nsaenz@amazon.com>, 
	Nikolas Wipper <nik.wipper@gmx.de>, Mushahid Hussain <hmushi@amazon.co.uk>, 
	Sriram Nambakam <snambakam@linux.microsoft.com>, Doug Covelli <doug.covelli@broadcom.com>, 
	Jim Mattson <jmattson@google.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H . Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Paul Durrant <paul@xen.org>, Xin Li <xin@zytor.com>, 
	Francesco Lavra <flavra@baylibre.com>, =?UTF-8?B?UmFkaW0gS3LEjW3DocWZ?= <rkrcmar@ventanamicro.com>, 
	Liran Alon <liran.alon@oracle.com>, Arbel Moshe <arbel.moshe@oracle.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000008b6768066183bd3b"

--0000000000008b6768066183bd3b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 1:42=E2=80=AFPM David Woodhouse <dwmw2@infradead.or=
g> wrote:
> On Mon, 2026-11-30 at 12:23 -0500, Zack Rusin wrote:
> > On Fri, Nov 27, 2026 at 10:27=E2=80=AFAM David Woodhouse <dwmw2@infrade=
ad.org> wrote:
> > >
> > > From: David Woodhouse <dwmw@amazon.co.uk>
> > >
> > > The KVM_RUN after an exit which left an instruction to complete retir=
es
> > > that instruction.  Only MSR exits offer anything else: their 'error'
> > > byte asks for #GP instead.
> > >
> > > Define one set of values for such exits: complete the instruction,
> > > inject #GP or #UD at it, or do nothing and resume the guest as
> > > userspace left it.  Add the x86 helper which acts on them; a guest wi=
th
> > > protected state can only have the instruction completed.  No exit tak=
es
> > > them yet.
> > >
> > > Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
> > > ---
> > >  Documentation/virt/kvm/api.rst | 50 ++++++++++++++++++++++++++++++++=
++
> > >  arch/x86/kvm/x86.h             | 32 ++++++++++++++++++++++
> > >  include/uapi/linux/kvm.h       |  9 ++++++
> > >  3 files changed, 91 insertions(+)
> > >
> > > diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/=
api.rst
> > > index e95c9cda085d..d15dddd79e5b 100644
> > > --- a/Documentation/virt/kvm/api.rst
> > > +++ b/Documentation/virt/kvm/api.rst
> > > @@ -6976,6 +6976,56 @@ to the byte array.
> > >        to complete pending operations without allowing any further in=
structions
> > >        to be executed.
> > >
> > > +.. _kvm_insn_action:
> > > +
> > > +Some exits which need completion let userspace choose what the
> > > +completion does with the guest instruction that caused the exit.  Th=
eir
> > > +descriptions say which field takes the choice, and when.  The values=
 are
> > > +the same for all of them::
> > > +
> > > +  #define KVM_INSN_COMPLETE    0
> > > +  #define KVM_INSN_GP          1
> > > +  #define KVM_INSN_UD          2
> > > +  #define KVM_INSN_RESUME      3
> > > +
> > > +KVM_INSN_COMPLETE
> > > +  The instruction completes: KVM writes its result, if it has one, a=
nd
> > > +  retires it, i.e. moves RIP past it, clears RFLAGS.RF and the inter=
rupt
> > > +  shadow, and honours single-stepping.  KVM sets the field to this. =
 RIP
> > > +  must still point at the instruction, and RFLAGS be as the exit lef=
t
> > > +  it: userspace which changes either retires the instruction itself,
> > > +  with KVM_INSN_RESUME.
> >
> > Our userspace returns arithmetic flags as part of the hypercall
> > result: a successful VMware hypercall through VMCALL returns with them
> > cleared.  Could KVM_INSN_COMPLETE allow userspace to update the
> > arithmetic flags that an exit defines as outputs?
>
> Yes, I suppose so. Although I think we're inconsistent about that,
> aren't we? For most exits kvm_skip_emulated_instruction() will consume
> what userspace sets, but if the exit is raised from the *emulator* it
> doesn't. Should we fix the latter? Or just keep quiet about it and let
> it continue to be inconsistent?

Right, I'm not exactly on home turf here but it seems to me that when
KVM completes an emulated MSR or register-write exit, it writes back
the decoded next RIP and the emulator's saved RFLAGS. Neither exit
defines arithmetic flags as outputs, and the hypercall exits don't use
that path, so I'd leave the emulator alone here.

> I think I can fix the Hyper-V exit to check the RIP, perhaps only under
> the new CAP as it's strictly an API change?

Gating the RIP check on KVM_HYPERV_HCALL_RET makes sense to me. If
userspace moves RIP today, VMX advances the new RIP by the instruction
length, while SVM can use the NextRIP saved at the exit.  KVM still
writes the hypercall result on both.

> > > +
> > > +KVM_INSN_GP, KVM_INSN_UD
> > > +  The instruction faults: KVM injects #GP with a zero error code, or
> > > +  #UD, and RIP stays at the instruction.  Every exit which takes the=
se
> > > +  values takes both; userspace chooses the one which the CPU would r=
aise
> > > +  for the instruction.
> > > +
> > > +KVM_INSN_RESUME
> > > +  KVM does nothing for the instruction.  It writes no result and inj=
ects
> > > +  nothing, and the guest resumes from its state as userspace left it=
.
> > > +  The instruction has not retired, so the interrupt shadow and RFLAG=
S.RF
> > > +  stay as they are and no single-step trap is raised, neither a #DB =
for
> > > +  the guest nor KVM_EXIT_DEBUG.  What the guest sees is up to usersp=
ace:
> > > +
> > > +  - with an exception queued by KVM_SET_VCPU_EVENTS, the guest takes=
 the
> > > +    exception at the instruction;
> >
> > One thing I'd mention is that queuing a pending exception requires
> > enabling KVM_CAP_EXCEPTION_PAYLOAD and setting
> > KVM_VCPUEVENT_VALID_PAYLOAD.  afaict later KVM_SET_REGS clears the
> > pending exception, so userspace has to write the registers first, or
> > mark REGS and EVENTS dirty on the same KVM_RUN.
>
> Makes sense. How about this:
> https://git.infradead.org/users/dwmw2/linux.git/blob/exit-insn-v4:/Docume=
ntation/virt/kvm/api.rst#l7075

Looks great, thanks. Just wondering now, should we also mention that
exception.pending requires enabling KVM_CAP_EXCEPTION_PAYLOAD and
setting KVM_VCPUEVENT_VALID_PAYLOAD or is that obvious?

z

--0000000000008b6768066183bd3b
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
xdExxGNLq9uxbP924CHmyEC4CbxC51I9mrAXPS9lHdlU6xAddGvOsgF70Bl9qdvgqAzj1EpTpjqu
U64W+0sU72yqJX/gmuisptReYZIRQz6Pycuv0o1F6x8Q1ZABN/MYRSNGjuoNo4dwWnjiLlAUUBBs
/2Rq/kW1NPtxWyYb2m/6a9T+JXOO4EG9g65Va3bk1hg6QDZhrL1jSlov0AjpAl3PYyONtYcNPfvS
QOAqrLQIhWcCl/shEIMZ1qxZlnYGH4cCAwEAAaOCAdswggHXMA4GA1UdDwEB/wQEAwIFoDAMBgNV
HRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3NlY3VyZS5n
bG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEFBQcwAYYt
aHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1UdIAReMFww
CQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIBFiZodHRw
czovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAyhjBodHRw
Oi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwIgYDVR0RBBswGYEX
emFjay5ydXNpbkBicm9hZGNvbS5jb20wEwYDVR0lBAwwCgYIKwYBBQUHAwQwHwYDVR0jBBgwFoAU
ACk2nlx6ug+vLVAt26AjhRiwoJIwHQYDVR0OBBYEFI+Az1XxL634aylecqemNI8B3e1QMA0GCSqG
SIb3DQEBCwUAA4ICAQCnVvUwRitxjbMAX/hy7ILE7exPOp91wk6BPgeQ33wyzdNUH87fGgWfp9e5
QseH4a6v+1k/d/UfSZnAmaQ02+/l9iqVqPxU8UN+DCcajAOXFUUDgT/04Klk+ZyaaK9XP+I/qdeC
0vOrZoBIOeVrjknPk+H3Vibtgz5TZgf1VVkzYVSbtxzgFmb+qnuGX3uF5gCxLpUzveLjzVxUcQRi
140uDh2gT6r7wD85MiSP4NWzwyBoCiGoecapUSOGBmIH8OLPeFNSu0tm9oMTdmP9pRd1U8vJ8KXi
HEK2s+G90bCBWKbDUYIPtNEGaNbYHR+39bfkhKh5MW7QcjY8Lps1AMg6o57ZpUzKoBaQvJDSapDE
CxGWyl+LhwqayNSyN2YJ9xdfJ/px9KWz5aQck3pcn6Btf2knvlsBwup/Bd4U1WGPtvaalI6EqTlB
5PjUxGUky8Z9HPhrAxmgC7RVpUQfyCeUboYBlq/w+ZF+bW0R65ITuJ9FLcpfvS78Byfe4k0bBnJl
SNd/GwH7Eum7lKVRYQfV6r6kBfOCH1KcOboYxFZzGGvijaPBSZK5tajkpnccTtuYB+rAqwhcSHJG
acn3OxGYi9WPM3V3cyH7C54e0tCDhade9Igbt9wJiaoGF8lUxa7fi13bsQXD2DXxoKNDBLD1skfa
ud69Jmnvttt7sZyhhzGCAlcwggJTAgEBMGIwUjELMAkGA1UEBhMCQkUxGTAXBgNVBAoTEEdsb2Jh
bFNpZ24gbnYtc2ExKDAmBgNVBAMTH0dsb2JhbFNpZ24gR0NDIFI2IFNNSU1FIENBIDIwMjMCDCqU
2SIMuM8/fjS+izANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQgLSSru7Z25cZrHLAP
wGVEYsrUz77qBW5NC4ZVnqfLsAMwGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0B
CQUxDxcNMjYxMTMwMTk1MTQ4WjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFlAwQBKjALBglghkgB
ZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzALBglghkgBZQMEAgEw
DQYJKoZIhvcNAQEBBQAEggEAfFERdOTRXL6E7+XCxgFJAw21IEXayUm9kTbpqc/IOFKmr1H4LhUS
FLh5/u6OTJZWYEa/kM7hHhkQvGSyUHJlo/r885EC/goVJbsr4tVq8G8pYnuwwFN9WF8a187Xqplp
Zvg6M1jCRm3dmioxPtlwdWWI/95YTehNydLjGIPHRGcJPFdMIDnbC1GbTX0/6EPLz6Iv5RylnUzd
ui/j+5UrPZ7N8eqJOI1V0f8uxCwLVLa3EQY465TQkW59pAqyp+8RbDX0TZuZJOt6jM+r0Ke/Twa4
KidVDqPFUEvqIqNF0LQDYx6pkQcBYPhGYpatOezvN6L1bUzsnNwNrrfzEAzhRw==
--0000000000008b6768066183bd3b--
