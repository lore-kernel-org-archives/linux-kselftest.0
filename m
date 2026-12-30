Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648565;
	b=PEO2q7IlHQ2OaO+sL+WAX1+RKnC6gkdqcMOYf55HJVm4KzPG2O01vgL/anY+6d0QKvg/
	 sBpN2HJffR451BGDJ6X8azRs7CpcHpVUWOnIak7CUfAthZhI+PcYn3w04tjtWr7Vq/PVB
	 L1MNDV10sU4YucLqtUPOjfjeT4Vy86uVM1FtJu35Q91PYiJ7tFmE1lo0ijCRO0rfMKc+i
	 HhzuDaFIwqaO/E0m8GLcA3Z5KAHFj58wIg8hooPiLq2H8AYogJmO1yBn/ZnveuknwITis
	 2tjoMMXOf7689lV7nWaKQqf2nXJlBIUGvCt6nLcgoQPZFO7c5Dmfl20ao0I51yn2WIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648565;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KUqKBzz2aEyFHJUPZD00BNpJWQcoO/L/1M3Vgs8lktU=;
	b=4+mcGCpWbdQcWtLmLZKj9QpwtVt7iz/GdQh5rc9PXg0ovp4swm10Ry+NqQSQaBJ8MK6Y
	 eSyATUNtRzB5GWJ1nz4+DJBmeI+xOL6mLq/Bkke7nw/LAl/ChDDOTipVAnXsmoOxZwhO+
	 AVDCGeWWxp0D3jm01p3athqQ6W7soCms5MkRu0qFUBn7cfZUNPkjd+Wzxlk+o9OS62cGX
	 uoTzcg/PqoBnsEeFJ1+FgKaYGJRSHr4mHRryDsXYxIb4Q+8X+YSjzEoJ+d9MhK5pVpu0S
	 qbqolp24m2u0ex+zR92NI/ERRvRhRUZcaLSdlJOYjfzVlyiWUN4YuSJMp0cNBh0vGDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector2 header.b=VceeIFlA;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B94606A31F
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 16:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B94606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector2 header.b=VceeIFlA
Received: from mailtransmit02.runbox ([10.9.9.162] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xiweW-00DKND-4h; Wed, 30 Dec 2026 17:35:52 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector2; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:
	Cc:To:Subject:From:MIME-Version:Date:Message-ID;
	bh=KUqKBzz2aEyFHJUPZD00BNpJWQcoO/L/1M3Vgs8lktU=; b=VceeIFlAEdd+X29U4phnMgLWfk
	nXEMQvrBpS0K/E7NE8y1E0m9S8/YRe0BUborCYY4tRYDSKnQdXAIlTePVXileYdrK0hhLM0d28L8o
	H1O49nU08pfZyfq83UDwyYmmGhiWBKixcH4OBuiMWZ+KtAyEGT+jrEomvK1eRvy0FEdViiMKUZNZt
	4SI1pJMCS+7Ll0xuO2V8G/RZtHdeIbaQSfY3SABhgimuASlFbCIfzDiYWuVhr1h+MOdISYNY5V+Il
	U3UXsC9Yt666viecfHzlod7YUs0UuF4UCQkomMH2QJ2W4SlGj9+LK1rdPewsgj0AuUQbOJGgwVpVP
	n3SCfksA==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit02.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xiweP-0002hb-Oa; Wed, 30 Dec 2026 17:35:45 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xiweB-008fC0-Da;
	Wed, 30 Dec 2026 17:35:31 +0100
Message-ID: <6861e5c1-bfc2-4c42-a2a2-82afe3bf2580@rbox.co>
Date: Wed, 30 Dec 2026 17:35:25 +0100
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Michal Luczaj <mhal@rbox.co>
Subject: Re: [PATCH net v2 2/5] selftests/vsock: make terminate_pids()
 synchronous
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 "Michael S. Tsirkin" <mst@redhat.com>, Shuah Khan <shuah@kernel.org>,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
References: <20261217-vsock-ns-loopback-seqpack-v2-0-27b740ab40e6@rbox.co>
 <20261217-vsock-ns-loopback-seqpack-v2-2-27b740ab40e6@rbox.co>
 <ayxMjdPpS8euv88v@devvm29614.prn0.facebook.com>
Content-Language: pl-PL, en-GB
In-Reply-To: <ayxMjdPpS8euv88v@devvm29614.prn0.facebook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 23:34, Bobby Eshleman wrote:
> On Thu, Dec 17, 2026 at 10:33:46PM +0100, Michal Luczaj wrote:
>> Cleanup kill()s socat and returns immediately, without reaping it. Between
>> the signal and the actual exit, socat may still hold some shared resources
>> (e.g. port number), so the next iteration can fail. Fix that theoretical
>> flakiness: wait for the process to exit.
>>
>> Signed-off-by: Michal Luczaj <mhal@rbox.co>
>> ---
>> Note: one unusual user of terminate_pids() is `vm_ssh ...` cleanup in
>> check_ns_delete_doesnt_break_connection(). Should it be handled solely by
>> terminate_pidfiles()?
> 
> I can't remember exactly anymore, but I vaguely recall there being a
> reason for its usage of terminate_pids(). Very possible
> terminate_pidfiles() would handle whatever issue was being solved too,
> but not sure.

For "vm_ssh ... &" terminate_pids() sends signal to subshell that executes
vm_ssh(), not the ssh itself, right? Subshell dies, ssh gets re-parented to
init. It terminates later when qemu goes down and connection is lost. So I
guess it's all good after all.

thanks,
Michal

