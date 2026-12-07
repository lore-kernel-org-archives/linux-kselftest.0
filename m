Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681816;
	b=cL0f4yZ5CdikCBBfQHe+d+wk6jMID4xvRNfZzZiP7VOupnsOvyjCFyPeGKnVWidhJwbi
	 05WnXbrPXZE4IZ/+GWH49h738Qo88l7Mj+ZBOnO9Vwwy4L2Ed00TLVaIqnCzDaVSr06X9
	 ZTxnkdETefuZPgispDWyCFJd7PjlgIVhrxw1PxRsgKDDng+iDsNEehpdF16phVuNQtJCv
	 T90R+uuhZtW1xJ1cbWm4UiRIkDigfGL4gnFM0JF+kU4cmNwoo3v1lbCCoRhbPPohFz8nH
	 agazctQ1Af3ZHXxDMVCzh1Mqrd2FitaujKMc65CEk0qC36F4BxfEAQGuKw26fmKbemA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ommXUU1ysG7LFkLYofRyhjGSsvnh87LrV/AWcm1L7P8=;
	b=XY+9qBOdw4WNT1ONQNYoBYD1OU738KoFZUrR/2W7tdmuXg62v2Fj8W27c65qdBMN1miO
	 j30JV66JnI3ly5kEHpmEzV2aQcC0GdOdQ0qpAbXd6VHt9OHnukkgCLMZq86K/PNEiP+4g
	 2U/DCTVZhPV1iS1+h84z7EUgU/OVPppbNWXjrMG+8I/gBtCY+apLFw82M+6GUIpn6fqJw
	 axCcXTo805wV26k9EL4CmJ68YxOPa+WuBafqKg5yeI8RKRQ52Ygkrb5g9niTgtRsGnHrU
	 dMKAzFdVqpbg02239ugQfaZO0q/N2XKUD3LeE0odcDZFXap0MMeEX4XmtTDBPmWtZyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fxRbx8r7;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC77E606A33A
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 22:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC77E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fxRbx8r7
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f04004edf1so26409515ad.3
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 14:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681815; x=1797286615; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ommXUU1ysG7LFkLYofRyhjGSsvnh87LrV/AWcm1L7P8=;
        b=fxRbx8r7tqgzymjLxJyRn79aUxJmYPfQ0X3tGmIEI6x/uw3fcNDy5I4T29grEUWm9g
         oCZQmPwqGlOjrVd377AGvHuBjbf2GnEyjyLdm06BuHzvBu9DDl/oCDM2YdGqLqK3fZTH
         jQRF4HgnIfIc9Kjmj3Q/04eHhef26Atq08MDHZgk5SCyX1jMBogevxD+bbwDzm/+5nA2
         QC6mB5nOWmqcZdUFDbqug/yxwiKlsLp/ZgIS91PxhXfOGfgTlMofYchRKfNsQHloNq6X
         +7ZLbbfSNwVpeJRdhiA0K8xYMKkHGj3+M2K251/E4o8J/SmyWP9N5biIT674traWh4if
         QVBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681815; x=1797286615;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ommXUU1ysG7LFkLYofRyhjGSsvnh87LrV/AWcm1L7P8=;
        b=NRrRTf8JqfiRWySIAoGHWARWgdhR0iBbbbkx/Mwr4ooh3XEqmv37e7e5euh2VXo6XZ
         B5zbl6o4BTlojsGAyJ7U2A76rai8Y7zn5ujmc1XA4nQZl++0Kxe92bthk53di/tGrgzJ
         4r/TqaopnRJ36k6YDzbCwgYzSUvqky817qtof59Fd3oaFDR+/TL8arBLuyEHGhCxK/Ce
         0/I0A3t0Fx8KBqPM5GcRo+NO7Eb80HcjhoxVHgDfdH5Rq3IIfG7A4ZlItU3ZEempbnwh
         7T0f/s3AareNPc/o/zPcoFBMG8jmeSVRk3jjFvOQrw/j7M0jwhUyPEWL/Nd9GJ/gE6D4
         YYmQ==
X-Forwarded-Encrypted: i=1; AL+hErGz8D4AwyLWZQ6DghlnfbC97/d+uUwI3w9Ab76dQ7KyjaGKA1XeD0TZRa9LnJkxUe2T0Van0siP4VnR4k9mbYE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaPypofG0Wmf/Vf6mLeoZeEdybvMcSrI5vZHHqbsk/dCWSdSwZ
	S3TACpFs0z5Y622uMDnWn8kPPpQh1UAwrkaJsOJu2FamVPVrLpWsDnVYnKI8h2W8NHwU/P1x3zs
	gIq8hRg==
X-Received: from pllj7.prod.google.com ([2002:a17:902:7587:b0:2ed:5073:70bd])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:cece:b0:2ed:379:1592
 with SMTP id d9443c01a7336-2f1ba1a1933mr124129225ad.26.1796681814912; Mon, 07
 Dec 2026 14:16:54 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:22 -0800
In-Reply-To: <20261015201940.1655956-1-sohil.mehta@intel.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261015201940.1655956-1-sohil.mehta@intel.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668142252.60286.15571359851341338255.b4-ty@b4>
Subject: Re: [PATCH v5 0/6] KVM: x86: Add LASS virtualization support
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, kvm@vger.kernel.org, x86@kernel.org, 
	Sohil Mehta <sohil.mehta@intel.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
	"H . Peter Anvin" <hpa@zytor.com>, Shuah Khan <shuah@kernel.org>, Binbin Wu <binbin.wu@linux.intel.com>, 
	Peter Zijlstra <peterz@infradead.org>, "Chang S . Bae" <chang.seok.bae@intel.com>, 
	Kai Huang <kai.huang@intel.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Chao Gao <chao.gao@intel.com>, Yosry Ahmed <yosry@kernel.org>, 
	Claudio Imbrenda <imbrenda@linux.ibm.com>, David Matlack <dmatlack@google.com>, 
	Bala-Vignesh-Reddy <reddybalavignesh9979@gmail.com>, Kishen Maloor <kishen.maloor@intel.com>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Farrah Chen <farrah.chen@intel.com>, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Thu, 15 Oct 2026 13:19:34 -0700, Sohil Mehta wrote:
> Linear Address Space Separation (LASS) is a security feature that blocks
> accesses across the user/kernel boundary based on bit 63 of the linear
> address alone, before any page walk is performed. Host support for LASS
> has been merged [1][2]. This series adds the KVM virtualization support.
> 
> Patches
> -------
> I am posting a refreshed version because kvm-x86/next has advanced and some
> patches needed to be rebased. v5 contains only a couple of minor changes.
> Overall, the series is ready for maintainer review (and potential inclusion
> in the next cycle).
> 
> [...]

Applied to kvm-x86 misc, thanks!

[1/6] KVM: x86: Add an emulator flag to differentiate branch targets from fetches
      https://github.com/kvm-x86/linux/commit/1baef42d4cfd
[2/6] KVM: x86: Use linear_read_system() to read the TSS I/O bitmap
      https://github.com/kvm-x86/linux/commit/da9607dbb194
[3/6] KVM: x86: Add LASS violation checks during instruction emulation
      https://github.com/kvm-x86/linux/commit/a183dc1b29e0
[4/6] KVM: VMX: Implement LASS violation check
      https://github.com/kvm-x86/linux/commit/dfb113cda3fb
[5/6] KVM: x86: Virtualize LASS and advertise support to userspace
      https://github.com/kvm-x86/linux/commit/ec1d9da39d95
[6/6] KVM: selftests: Extend set_sregs_test to cover LASS
      https://github.com/kvm-x86/linux/commit/90df48ba78b6

--
https://github.com/kvm-x86/linux/tree/next
