Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781585;
	b=En9iDAqUwYkLnT09WMXWQcgAU8Tc60khtANFWCKbRIypeMxI1BrHzspj3L7kMuVAScH6
	 TnfadM94nNTOTYDDpK8qv0jVuoLUPf+2iOhDRbxIwXT4AGYB/NOR9zklXTp058bpIL0/2
	 dy9oEppAAINL0O158aanHTUrnZXyx33JmyngiBnXBUuapUf5nERQOcRj32a2FlA994X45
	 1YkWGIsaKXCSwm8n77YrcAXiUq1MSBjoVMkyicHgk0tTKw1PCIQxmw4ass/NgFFfrqM9+
	 0UvMTk3OllgL1yXL0lHgl9to3UiY/BcKMz7FF7vuPwsqbTYRNIim6Xr04el5Ex3VMxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781585;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=oykhmLmbIPGADS3Zn50GP243306699vfJDQlk8xShW4=;
	b=EwYPd9nC3/Ht0kabc+buX0jskmx/K2CoNf/NwMp24xtoN7Q7egqUi5aSlMmtt824WWYx
	 1K7phjRygKHEJ69PW9MvkKtl+8QY+cdrN4KTUXBzsFP9kdJ4oz4C5E0xSC/GIh6RJex2c
	 gwL5GN1tJVkw+Zvo0/JTelyc+pehwE+Fl3bAkB3WM1/pKRYSxMVNsw68lkPSt8DrWVOtX
	 v7ruEY0Yz6oay8e8dz6PQj/lOi3riqFfq9nZf9bTGEnSHrpI9UEBunrue6fYZ4WIWFhmy
	 yk40irYSW7BODW0VTPdga0S0IkEfb5i3X9djGUQa7l8q69SbzsuB1Q/BPAml7SimvNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gTVAsdz4;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=k2lOtc2b;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEECC606A6A5
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 01:59:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEECC606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gTVAsdz4;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=k2lOtc2b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796781583;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oykhmLmbIPGADS3Zn50GP243306699vfJDQlk8xShW4=;
	b=gTVAsdz4BwOw3sZeucPbviaFdw/tZk3lymKKMnM7XX0BSbht0EGqmC1hdpAKJ/eZ05a2fS
	tgCuc3uZuGRyMv0MTNGH9bDD4LCJoNC7UhWLXAOTEpU0n3Xy8+ZuqPhcmqgMfwdJCjwAt7
	J8mLgIoEe+lzL6o4PggAIhgICpdA+m4=
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-663-EaCdQtX1N0-z8-q_8nLGiA-1; Wed, 9 Dec 2026 01:59:42 +0000
X-MC-Unique: EaCdQtX1N0-z8-q_8nLGiA-1
X-Mimecast-MFC-AGG-ID: EaCdQtX1N0-z8-q_8nLGiA_1796781581
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38751f8cc15so1155258eec.1
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 17:59:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796781581; x=1797386381; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oykhmLmbIPGADS3Zn50GP243306699vfJDQlk8xShW4=;
        b=k2lOtc2bpRiXivBEIbgXSj8xQpOAFikIHKkWaLO2eVUcf3RSxJIa69S4XMdo095qo/
         sM2E8SX5+fN4tdRTMJ4gtSnJCJqNpVDE1eC3FNrYgf3OT7b8WLMg8F0ttM0PmPl5HpI6
         W/HtK91mnqM5FA+5dsxT03BoVK/IOFTREBTdJdTOyFxE2KOwylpg8wSw+LulHWNWb6uw
         /6XrFQjOD8Kd/I0zKme792Y+N3HLTdJjaZfs8wK3UthMg0ls5O7kXXnGVRIu3G9Ixjpd
         yanyU/Keo0oxhajRQP6V/9vZSj+lYWDL7SgD5pqHLSiHeL3m0o/B7WbiSJ2/vs2UOduo
         GP6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781581; x=1797386381;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oykhmLmbIPGADS3Zn50GP243306699vfJDQlk8xShW4=;
        b=Nusri+YKuQEfduIe3rh7RXqGmRujwpav1nuTuHA/baB08s9LncLLD/B+QoUf52X/rZ
         /gg/k+JdQ0Q/4zBK63rMogGQi+m+zIBoIEWHQC36NPqq3nKj0rXkunG055ivF++g0PWl
         8XDj+wMDd8JkHlCHes8ygt2j1cL0akKk5P4l8XsKVkZZtb9liyhIZimQO8jDGQdNXNfF
         M7N99nqprit9UW3gl84tCiqRGbgvR+p+jrzFKumERLWfKpqMWfr1PZUg4PxCzGx1xYzO
         YwFv8cHsgHt84KO0bh5CLszMIV4xFmq7rsGszwVveSEhhlsO06fU8hBg7iFhKDkSCQrE
         BO1w==
X-Forwarded-Encrypted: i=1; AL+hErEur1AwTc+FKiYRPWziOJf1K6k+q3hjXo9x/x885FzSJJs0VVsOkTP+/SG3DYTP8JJlINvtnx2G9nHrJeU4SOA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvZ8jTehRbyACHvoYechtUiVLG1gZ3vCg56QDa/pHC7VxUblyH
	EztPG64CpzTheKkYQZV69xMvRuzE9rIbuwqJ3QxRDr/pcKv1m8Jmh9NXdNJXypMvfu3f5v/Hx1x
	RQeob8zi6RFXewd+4UhcVyjqPDvwV4D5ezCW06PFUiZ7PX1CS5hC5C6uMDcb6pT4gXW4jlA==
X-Gm-Gg: AZFdTZfFpN1HX3J0qTVK02pVrxHbd+PfF6T9iJGY90xSldL7cNWo4bSKMJXvwwqCz+y
	oXIJ4csuO8P1z4hdoGAfId5Qxo4tDoCiM/1CWQQWGG+FSy8FbdGCZ13acwNYV8ruAdSO5lL1yak
	ucyJ4LsxhPYNmBQRdDD2oVYyR7us+TbxP2LZVEfY95erGsWt5MBOx0p1geVk+L/j/sWQaTlXYQL
	0mK7t+I5Y8z2N5RG6papL4wS0AFOVLZOF1faC4bEO4BlKlx8Y1X06ca/haZgJzsHX1aiEw1M7sb
	zuW0ddgUU5nPvqXFrLUoJqCxwssH1LfFMtsgcH6slj6slAra0DOhHVN6Z0sHbp7fTIjNPDvrdTi
	70p1cWF0X+sGT0CE/DRfntI2neK9VM82ZnYP/bwW5fjHx2qJ0ot4gqsv60uKbFqSKrINSxl116w
	4ZltqeJA==
X-Received: by 2002:a05:693c:2204:20b0:387:4a26:f4d1 with SMTP id 5a478bee46e88-389bc5929aamr1257068eec.41.1796781580961;
        Tue, 08 Dec 2026 17:59:40 -0800 (PST)
X-Received: by 2002:a05:693c:2204:20b0:387:4a26:f4d1 with SMTP id 5a478bee46e88-389bc5929aamr1257030eec.41.1796781580275;
        Tue, 08 Dec 2026 17:59:40 -0800 (PST)
Received: from smtpclient.apple ([2600:1010:b06f:aa92:a556:6ff2:2517:6f38])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm2482235eec.17.2026.12.08.17.59.38
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 08 Dec 2026 17:59:39 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.100.1.1.12\))
Subject: Re: [RFC PATCH bpf-next 2/5] x86/fpu: Implement user SIMD register
 access
From: Derek Parker <deparker@redhat.com>
In-Reply-To: <976d3d02-f650-48e3-ac15-79f15cb8bb8c@intel.com>
Date: Tue, 8 Dec 2026 17:59:26 -0800
Cc: bpf@vger.kernel.org,
 ast@kernel.org,
 daniel@iogearbox.net,
 andrii@kernel.org,
 eddyz87@gmail.com,
 memxor@gmail.com,
 tglx@kernel.org,
 mingo@redhat.com,
 bp@alien8.de,
 dave.hansen@linux.intel.com,
 x86@kernel.org,
 mhiramat@kernel.org,
 oleg@redhat.com,
 peterz@infradead.org,
 rostedt@goodmis.org,
 linux-trace-kernel@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <0C0F079D-5C75-4817-930C-FFB061A35426@redhat.com>
References: <20261208213000.2441599-1-deparker@redhat.com>
 <20261208213000.2441599-3-deparker@redhat.com>
 <976d3d02-f650-48e3-ac15-79f15cb8bb8c@intel.com>
To: Dave Hansen <dave.hansen@intel.com>
X-Mailer: Apple Mail (2.3901.100.1.1.12)


> On Dec 8, 2026, at 3:24=E2=80=AFPM, Dave Hansen =
<dave.hansen@intel.com> wrote:
>=20
> On 12/8/26 13:29, Derek Parker wrote:
>> On x86-64, register numbers 0-15 select XMM0-XMM15. Copy the low 8 or
>> 16 bytes even if the task uses AVX or AVX-512. The upper YMM/ZMM bits
>> are not returned. Return -EINVAL for register numbers outside 0-15 or
>> any other length, including 32 and 64 bytes.
>>=20
>> Read from the task's fpstate. Save live registers first, without =
setting
>> TIF_NEED_FPU_LOAD. Sampling should not force a restore on return to
>> user space. Return zeroes for an SSE component in XSAVE init state.
>>=20
>> Check for an active fpregs_lock() section before taking the lock. On
>> KVM guest exit the fpstate pointer can already refer to the task =
while
>> the hardware still holds guest registers. Checking ownership under =
the
>> lock alone would miss that case. Once locked, reject kernel FPU use
>> and guest fpstate before copying the register.
> XSAVE and the FPU code is ... not nice. We're going to need
> substantially more motivation than that to justify something poking =
this
> deeply into its core.
>=20
>> +static bool fpregs_lock_active(void)
>> +{
>> +	if (IS_ENABLED(CONFIG_PREEMPT_RT))
>> +		return preempt_count() & PREEMPT_MASK;
>> +	return softirq_count();
>> +}
>=20
> This just seems like pure voodoo. I don't even know what to say. This
> might actually _work_ implementation wise, but it seems like the most
> fragile of fragile hacks.
>=20
>> +/*
>> + * Read 8 or 16 bytes of one of the current task's user XMM =
registers.
>> + *
>> + * Save live user registers to fpstate as fpu_sync_fpstate() does, =
without
>> + * changing TIF_NEED_FPU_LOAD or forcing a restore on return to user =
space.
>> + *
>> + * A kprobe can run in the middle of an FPU state change. For =
example, on
>> + * guest exit fpu_swap_kvm_fpstate() switches the fpstate pointer =
back to
>> + * the task before restoring its registers. Reject nested =
fpregs_lock()
>> + * sections before taking a snapshot. Under the lock, =
kernel_fpu_allowed
>> + * and is_guest tell us whether the kernel or a guest owns the =
registers.
>> + */
>> +int arch_read_user_simd_reg(u32 regno, void *dst, u32 len)
>> +{
>> +	struct fpstate *fps;
>> +	struct fpu *fpu;
>> +	void *xmm;
>> +	int ret =3D len;
>> +
>> +	if (regno >=3D 16 || (len !=3D 8 && len !=3D 16))
>> +		return -EINVAL;
>> +
>> +	if (current->flags & (PF_KTHREAD | PF_USER_WORKER))
>> +		return -EAGAIN;
>> +
>> +	if (fpregs_lock_active())
>> +		return -EAGAIN;
>> +
>> +	fpu =3D x86_task_fpu(current);
>> +
>> +	fpregs_lock();
>> +
>> +	fps =3D fpu->fpstate;
>> +	if (!this_cpu_read(kernel_fpu_allowed) || fps->is_guest) {
>> +		ret =3D -EAGAIN;
>> +		goto out_unlock;
>> +	}
>> +
>> +	if (!test_thread_flag(TIF_NEED_FPU_LOAD))
>> +		save_fpregs_to_fpstate(fpu);
>> +
>> +	if (use_xsave()) {
>> +		/* An absent init-state SSE component represents all =
zeroes. */
>> +		xmm =3D get_xsave_addr(&fps->regs.xsave, XFEATURE_SSE);
>> +		if (!xmm) {
>> +			memset(dst, 0, len);
>> +			goto out_unlock;
>> +		}
>> +	} else {
>> +		xmm =3D &fps->regs.fxsave.xmm_space[0];
>> +	}
>> +
>> +	memcpy(dst, xmm + regno * 16, len);
>> +
>> +out_unlock:
>> +	fpregs_unlock();
>> +	return ret;
>> +}
>> +#endif /* CONFIG_HAVE_USER_SIMD_REG_ACCESS */
>=20
> Could you talk a little bit about the decisions you made to implement
> this with so many low-level pieces of the FPU infrastructure? Are =
there
> no other similar users? Was there no code to refactor that can has a
> similar role but can be reused for this task?
>=20
> Can we make this feature XSAVE-only?
>=20

Hi Dave,

Apologies, this series shouldn't have seen the light of day as-is. I
have a significantly cleaner (and saner) implementation that uses
regset_get() instead of all of these FPU changes, which turn out to be
unnecessary. Since this series is already out, I'll send the corrected
one as v2.

Sorry for the mistake, and huge thanks for the quick review, which let
me catch and correct this.

Derek

