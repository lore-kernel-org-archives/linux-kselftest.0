Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736559;
	b=4f/TzxzfHKvIEilVvdD7kaDPnqIfBTAMo6w0rC2cCWwHDFTd+qV3dPOY7FJNbWcIPMss
	 co/Y8jhF1lxBxSYxWllu9UKpPyBVmjCpW1XdmVsAt9qa2wk7beIu9KeE4n9cXGP+XL06g
	 crGDEGUG4JVgPETvoyjZlRz7ijk/oI3XceXCAfpJQCjGUgoK2aQqKtI03TjsX3qHumVuX
	 P7Qzoe7Sm9pZ8eRKtLxB8h2GdCPqDMveMCXZijx4BTLcMwzIv/0Du6oxvonie7r4EVxP8
	 VW4XEIJQtL96eNUZa80wRSyxqbZk1ety+5YmfIXzjBaYNUDk5FGZxVaobXzwihg+ctg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736559;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:In-Reply-To:
	 Organization:References:Date:Message-ID:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:
	 X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=Td9IlXHI7Yavn6OWLWyfE7UFI0G99hRcNmBvpNU0mhM=;
	b=G27lR2P+zcsK7oBVY2nP+C1VdhkJ68V244yq2ZAPvuvGNwSI8YG52gTdiKpTWl0okfNw
	 mE4aqZE7vxBBl06Z94gLzY+tlXMUat/+4UR6wONdSk+2oa5968Ds8AyP26O3uj0eCj6rl
	 UqdCprMya70Q5xsmSTiM99GsuzYA+trF/DDN8lgiIZwNLPf/y4QuVhsLCNHfDyi2x0tL5
	 bcgESD7fLu251jeDhVpgOdcA8m0Z5W3+5Vzma/F3n8o6P5IC9D6q5rUKaidN9SGxzgtTC
	 O93JPbc7Y+8Pf9XR1hkW+v62BH7H+GMscm/nNP1QBylrA/hYtLAH11hE0nD4v34hQ3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=HhWfKKZr;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FMJTgYms;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=HhWfKKZr;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FMJTgYms;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 187A5606A31F;
	Thu, 31 Dec 2026 17:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 187A5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=HhWfKKZr;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FMJTgYms;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=HhWfKKZr;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FMJTgYms
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 83B3F2240D;
	Thu, 31 Dec 2026 17:02:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1798736550; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Td9IlXHI7Yavn6OWLWyfE7UFI0G99hRcNmBvpNU0mhM=;
	b=HhWfKKZrC9qobc7jHYwSWDGgcTWtzzNfMROxgRrqpyFL36qBLXW5m1JhEs4+6//aVxPaZr
	IDPb1rXj0vDnq0d0ugMAEEnyuxOYBL1aDWzM6Znpw9IqPlKGZZb/4XhhrPYGtKy5mCM6uP
	v6WAEogjMh3CPTV5RfHMk4LPRBmT9qc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1798736550;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Td9IlXHI7Yavn6OWLWyfE7UFI0G99hRcNmBvpNU0mhM=;
	b=FMJTgYmsKs3nlc/0GqqOVz1usnnVi7WQHn0nFT+LprQVjlx+rJxuqerXvvFFEuMZMfwumh
	JXBwaxRGTMvkDdBg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=HhWfKKZr;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=FMJTgYms
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1798736550; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Td9IlXHI7Yavn6OWLWyfE7UFI0G99hRcNmBvpNU0mhM=;
	b=HhWfKKZrC9qobc7jHYwSWDGgcTWtzzNfMROxgRrqpyFL36qBLXW5m1JhEs4+6//aVxPaZr
	IDPb1rXj0vDnq0d0ugMAEEnyuxOYBL1aDWzM6Znpw9IqPlKGZZb/4XhhrPYGtKy5mCM6uP
	v6WAEogjMh3CPTV5RfHMk4LPRBmT9qc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1798736550;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Td9IlXHI7Yavn6OWLWyfE7UFI0G99hRcNmBvpNU0mhM=;
	b=FMJTgYmsKs3nlc/0GqqOVz1usnnVi7WQHn0nFT+LprQVjlx+rJxuqerXvvFFEuMZMfwumh
	JXBwaxRGTMvkDdBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E2788134A7;
	Thu, 31 Dec 2026 17:02:29 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 4a8AI6WKNmsAYAAAD6G6ig
	(envelope-from <krisman@suse.de>); Thu, 31 Dec 2026 17:02:29 +0000
From: Gabriel Krisman Bertazi <krisman@suse.de>
To: Alexander Arnold via B4 Relay
 <devnull+alexanderjarnold.icloud.com@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, Borislav Petkov
 <bp@alien8.de>, Peter Zijlstra <peterz@infradead.org>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>, Dave Hansen
 <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, Kees Cook
 <kees@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Elizabeth Figura
 <zfigura@codeweavers.com>, Paul Gofman <pgofman@codeweavers.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, Alexander
 Arnold <alexanderjarnold@icloud.com>
Subject: Re: [PATCH RFC 1/3] entry/sud: add PR_SYS_DISPATCH_TRAMPOLINE_ON
 core plumbing
In-Reply-To: <20261231-sud-trampoline-v1-1-450f07bf57c2@icloud.com>
Organization: SUSE
References: <20261231-sud-trampoline-v1-0-450f07bf57c2@icloud.com>
 <20261231-sud-trampoline-v1-1-450f07bf57c2@icloud.com>
Date: Thu, 31 Dec 2026 12:02:27 -0500
Message-ID: <87tsjt4c4c.fsf@cartola>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Spamd-Result: default: False [-11.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_TWELVE(0.00)[20];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	HAS_ORG_HEADER(0.00)[];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[icloud.com];
	FREEMAIL_CC(0.00)[redhat.com,linux.intel.com,zytor.com,kernel.org,codeweavers.com,vger.kernel.org,icloud.com];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	TAGGED_RCPT(0.00)[alexanderjarnold.icloud.com];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -11.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 83B3F2240D
X-Spam-Flag: NO

Alexander Arnold via B4 Relay
<devnull+alexanderjarnold.icloud.com@kernel.org> writes:

> From: Alexander Arnold <alexanderjarnold@icloud.com>
>
> On architectures with costly signal delivery (such as x86-64, where
> SIGSYS setup_rt_frame() saves extended FPU/AVX/AVX-512 state and calls
> fpu__clear_user_states()), Syscall User Dispatch (SUD) incurs ~1.5-1.6 us
> of kernel entry overhead per intercepted syscall even when userspace
> avoids rt_sigreturn() on exit.

Is the overhead solely from setup_rt_frame?  If so, could we have a
faster signal delivery only for SUD that doesn't save FPU/AVX/AVX-512,
by assuming the signal handler won't touch it?  I'd much rather we make
signal delivery faster for SUD instead of adding the complexity of a
separate return path.  I understand there are other problems for games
with sigreturn but it is not clear to me what they are.

Either way, I was asking Wine devs on another thread if Wine could
implement their critical Windows syscalls semantics using eBPF. If that
is at all possible, having SUD call an eBPF hook instead of jumping back
to userspace would be a cleaner approach. 

>  static void trigger_sigsys(struct pt_regs *regs)
>  {
>  	struct kernel_siginfo info;
> @@ -46,6 +62,7 @@ bool syscall_user_dispatch(struct pt_regs *regs)
>  
>  	if (likely(sd->selector)) {
>  		if (unlikely(get_user(state, untagged_addr(sd->selector)))) {
> +			sd->on_dispatch = true;
>  			force_exit_sig(SIGSEGV);
>  			return true;
>  		}
> @@ -54,6 +71,7 @@ bool syscall_user_dispatch(struct pt_regs *regs)
>  			return false;
>  
>  		if (state != SYSCALL_DISPATCH_FILTER_BLOCK) {
> +			sd->on_dispatch = true;
>  			force_exit_sig(SIGSYS);
>  			return true;
>  		}

From a quick look, this looks fishy.  These checks handle
unexpected values in the SUD variable and the case where the pointer is
invalid. Both cases are a bug in the application and not a dispatch
attempt.  Doesn't make any sense to set on_dispatch here.


-- 
Gabriel Krisman Bertazi
