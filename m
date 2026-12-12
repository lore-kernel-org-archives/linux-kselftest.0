Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070214;
	b=HupnDtt1upnGdoX3Y45KFabsTNmQ491F0w5HyJxX5uFjjw/Qn9WO3VHDZhGl+6skyjy1
	 zM+dVQXCOdh5Q7hn/T9/31wBNGm7hpB8c4PeRzDzlDoJMf51/KRoE9fm9cu0/BaI6VrTS
	 i23ak4t9mkVwypqKakwkvK0jswmvgWmnisid0Am/x2uPV4i2vXocwxmC5UmdEhw1Y605i
	 HMMPlK4RQpbSlK1CjwHMwBCLn4io0+fk5Yxp/ooYre+wSB/pDh3RZpVkbe0r3i5mJfvGI
	 jtyxkC10GNd2pVelgnr4EhX6PG6ZYipwnlHSFnc78E/o+xSzuJ5M7ypyj/+1VS8lzbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070214;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=KFYTc5auffWtnTTUCJe0CWQ4TxnMg3qcNmsXNH40Rt0=;
	b=Po8XUvXjuUA0lG8twrwpqQzaGeVhH/+5BSuWzVs3teiMrL6R/u7RelZlryEWWeSlRbRD
	 cpPiBTcGHHJ9cwZ4Ds16/YQxeT/TbOOa+fiUyfZoKQY1To7dnSY/bT3hhcLr3pMOZTemZ
	 g32TaoDYUqJTWaz93PxxzrIlefPYGj1rN67CqCW7TiaW6fqE4nav0UA/pMMssVzAjsOKy
	 YvNs3W7PK9jJhD4tLlKn6gV1I3hG43k0juyOgjWpUImQxIXAHviQkIxVFjkxPl9ddb95X
	 3vo6N/HUV64kN8XPqCS4D85aHBqYB78zPTHo1yDAwFGjY303WYmO54z7J/60j6VRjxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AcC3OVyE;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B918606A31D
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 10:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B918606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AcC3OVyE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797070213;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KFYTc5auffWtnTTUCJe0CWQ4TxnMg3qcNmsXNH40Rt0=;
	b=AcC3OVyEjDFzvpQn1rPFt1t264z0ih99oqIOyTk6CFtvE1hzagxG7VUDVScg3cQDo5cGMq
	JKA3o816DIy8HwlAZzd7XqKshTBTFjawRXftjd7Yh8RI5qpo94X1uwt+TrHg8AwuIfG/Ce
	C7DW0WxlBuDXKpDNfGuTW8yWfOp39Mw=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-595-iHsN6tDkN1ab7B0oIhDG0w-1; Sat,
 12 Dec 2026 10:10:08 +0000
X-MC-Unique: iHsN6tDkN1ab7B0oIhDG0w-1
X-Mimecast-MFC-AGG-ID: iHsN6tDkN1ab7B0oIhDG0w_1797070205
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A4F2B1956089;
	Sat, 12 Dec 2026 10:10:04 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 8BAAC30002D1;
	Sat, 12 Dec 2026 10:09:57 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: David Woodhouse <dwmw2@infradead.org>
Cc: kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	xen-devel@lists.xenproject.org,
	x86@kernel.org,
	Sean Christopherson <seanjc@google.com>,
	Paul Durrant <paul@xen.org>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Juergen Gross <jgross@suse.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Jack Allister <jalliste@amazon.com>,
	Dongli Zhang <dongli.zhang@oracle.com>,
	joe.jin@oracle.com,
	David Woodhouse <dwmw@amazon.co.uk>
Subject: Re: [PATCH v13 07/26] KVM: x86: Don't latch the Hyper-V TSC page from a superseded snapshot
Date: Sat, 12 Dec 2026 11:09:55 +0100
Message-ID: <20261212100956.1370769-1-pbonzini@redhat.com>
In-Reply-To: <20261111180922.4177927-8-dwmw2@infradead.org>
References: <20261111180922.4177927-1-dwmw2@infradead.org> <20261111180922.4177927-8-dwmw2@infradead.org>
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
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

On Wed, 11 Nov 2026 10:09:03 -0800, David Woodhouse wrote:
> From: David Woodhouse <dwmw@amazon.co.uk>
>
> The Hyper-V TSC page is rewritten from kvm_guest_time_update() when its
> HOST_CHANGED state is set, and latches to HV_TSC_PAGE_SET, which blocks
> further rewrites. But the state is set before the new pvclock snapshot
> is published (setting it takes hv_lock, a mutex, so it cannot happen
> inside the tsc_write_lock section), and nothing validates the snapshot
> the consumer is holding. Two interleavings latch stale parameters which
> nothing then rewrites until some unrelated clock event invalidates the
> page again:
>
>  - A vCPU handling an unrelated KVM_REQ_CLOCK_UPDATE completes its
>    pvclock read, is preempted (or sleeps in kvm_write_guest(), holding
>    hv_lock), a KVM_SET_CLOCK completes meanwhile, and the vCPU then
>    writes the page from the old snapshot and sets HV_TSC_PAGE_SET —
>    consuming the state intended for the new one.
>
>  - The state is consumed legitimately an instant before the publish,
>    writing values which were current at that moment and superseded the
>    next; the CLOCK_UPDATE broadcast which follows the publish finds
>    HV_TSC_PAGE_SET and rewrites nothing.
>
> For a KVM_SET_CLOCK stepping kvmclock_offset — a live migration
> restore — the page is left disagreeing with the restored clock by the
> full step.
>
> Close the first at the consumer: kvm_hv_setup_tsc_page() revalidates
> the pvclock seqcount under hv_lock — it must be under the lock, or the
> consumer could be preempted between a check and the consumption — and
> requeues the clock update rather than consume the state against a
> superseded snapshot. Close the second by re-marking the page once the
> new snapshot is published, with a CLOCK_UPDATE queued on every vCPU
> behind the re-mark: the broadcast from kvm_end_pvclock_update() can
> have been entirely consumed by then, and no vCPU in particular is
> guaranteed to ever run again. The hv_lock mutex which lets a consumer
> sleep across the whole update is also what serializes its write
> against the re-mark, so the queued consumer always finds either fresh
> page contents or the HOST_CHANGED state; guests which never enabled
> the page skip the broadcast entirely.
>
> Fixes: cc9cfddb0433 ("KVM: x86: hyper-v: Track Hyper-V TSC page status")
> Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
> ---
>  arch/x86/kvm/hyperv.c | 20 ++++++++++++++++++--
>  arch/x86/kvm/hyperv.h | 10 ++++++----
>  arch/x86/kvm/x86.c    | 36 +++++++++++++++++++++++++++++++++++-
>  3 files changed, 59 insertions(+), 7 deletions(-)
>
> diff --git a/arch/x86/kvm/hyperv.c b/arch/x86/kvm/hyperv.c
> index 5d2e3617c952..56da410a7f32 100644
> --- a/arch/x86/kvm/hyperv.c
> +++ b/arch/x86/kvm/hyperv.c
> @@ -1182,9 +1182,11 @@ static inline bool tsc_page_update_unsafe(struct kvm_hv *hv)
>  		hv->hv_tsc_emulation_control;
>  }
>  
> -void kvm_hv_setup_tsc_page(struct kvm *kvm,
> -			   struct pvclock_vcpu_time_info *hv_clock)
> +void kvm_hv_setup_tsc_page(struct kvm_vcpu *v,
> +			   struct pvclock_vcpu_time_info *hv_clock,
> +			   unsigned int seq)
>  {
> +	struct kvm *kvm = v->kvm;
>  	struct kvm_hv *hv = to_kvm_hv(kvm);
>  	u32 tsc_seq;
>  	u64 gfn;
> @@ -1202,6 +1204,20 @@ void kvm_hv_setup_tsc_page(struct kvm *kvm,
>  	if (!(hv->hv_tsc_page & HV_X64_MSR_TSC_REFERENCE_ENABLE))
>  		return;
>  
> +	/*
> +	 * @hv_clock derives from the pvclock snapshot current at @seq.
> +	 * Consuming the HOST_CHANGED state against a superseded snapshot
> +	 * would latch stale parameters as HV_TSC_PAGE_SET, which nothing
> +	 * then rewrites; the check must be made here, under hv_lock, or
> +	 * this vCPU could be preempted between a check and the
> +	 * consumption while an update completes. Leave the state alone
> +	 * and requeue; the retry reads the new snapshot.

	 * @hv_clock derives from the pvclock snapshot current at @seq.
	 * If the snapshot is stale, the HOST_CHANGED state would become
	 * HV_TSC_PAGE_SET but no one would trigger another update.
	 * Check it here under hv_lock, so that hv_tsc_page_status
	 * is stable.

>  }
>  
> +/*
> + * Re-mark the Hyper-V TSC page once a new pvclock snapshot is published:
> + * the mark made before the update may have been legitimately consumed an
> + * instant before the publish, writing values the publish then superseded.
> + * The consumer must be queued after the re-mark: the CLOCK_UPDATE
> + * broadcast from kvm_end_pvclock_update() can have been entirely consumed
> + * by the time the re-mark lands, since a consumer may sleep in
> + * kvm_hv_setup_tsc_page() (hv_lock is a mutex) across the whole update —
> + * the same sleep which serializes it against this re-mark. Queue on
> + * every vCPU: any one suffices (the page is VM-wide), but none in
> + * particular is guaranteed to ever run again.
> + */
> +static void kvm_hv_remark_tsc_page(struct kvm *kvm)

Maybe my English is not too good, but "mark" what?  Just make
kvm_hv_request_tsc_page_update return the state:

	guard(mutex)(&hv->hv_lock);
	if (hv->hv_tsc_page_status == HV_TSC_PAGE_SET &&
	    !tsc_page_update_unsafe(hv))
		hv->hv_tsc_page_status = HV_TSC_PAGE_HOST_CHANGED;

	return hv->hv_tsc_page_status == HV_TSC_PAGE_HOST_CHANGED;

and here you don't need a new function:

> +	/* As in kvm_update_masterclock(): re-mark after publishing. */
> +	kvm_hv_remark_tsc_page(kvm);

	if (kvm_hv_request_tsc_page_update(kvm))
		kvm_make_all_cpus_request(kvm, KVM_REQ_CLOCK_UPDATE);

Paolo

