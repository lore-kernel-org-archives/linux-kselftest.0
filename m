Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419864;
	b=SXgXtBcRJJZgriXVU7XI1SD6DauVABuO5qlOO+iW37yZ7ghumoFJwWiZwdIo5wXszZg8
	 uE7PeYiNsMebcKv6CjVj9qa26fKSPwVztURentJauLmdfa3FT1ls2ePvKQE5vdyWmzxSy
	 2KE86aMLNhZDqN+sNaAsqQTZgiTEmXSHyYwbFW+TnchrusWkDlCnXyN5//Vkwl71p8qbk
	 dFKZ5WfwgIdLOws8geOP43BrpVe3DwppeBMEpEZmvvysmj+3FtWF0e3lPL6p/Yqvj6piN
	 Q0cQVK6QewH0J37eMIzvdDcTWuPjZ8UtNvlQaO8kv/MiNDvYEdyg0YQNMyHpGsiil2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419864;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=4OVKd6XolPy/RnhlGzWJVol1kQ8oSVX6CcJx6T2W5m8=;
	b=kMJG7qQ3m/HuG3Ni53PuiMg8/xzFDO1SWbD1yKBWtEbz/pCU7xFDEEhpFguLRWHfqg3Q
	 VuuUOEj45eS6jivoTLR2NQCxiEnkeiMXNQOpoogsKzcBIm3OvPio1FJ3M+rFRfzPraFFW
	 CP+QZCGMqwps+hl1bcyDwgb+Olh0ih8VjOhKQ7PRzrTSoIfYqQXqtm76DNwam6cSgvZzO
	 fzUPi0XrELVIptX9w9T5tTJqS3fVzbz4qwRc/maxyzAz7xjbQqNrOfHFEmZkGWzhNAkx6
	 K0Fbum76gCPRuv4dsiqAHIxpqdgIz8ailbRSKL4anGb7PHG9lfKWmmmtIWp7jzJgJBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Kd5hnzr2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 022C6606A31F
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 11:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 022C6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Kd5hnzr2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797419861;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=4OVKd6XolPy/RnhlGzWJVol1kQ8oSVX6CcJx6T2W5m8=;
	b=Kd5hnzr2vQUwX8t5rqz+QZaN5U88+urV3PsCsP95591kgLoR7NgSSJU5WNbN24za0xuctP
	4CsV0Ua2Lv8glNvhyoBFtW7LRw/QTAdw+O1EAasvXuytcc8sr81iJP2dY6sVuqxsk5d+gX
	HSO+Xk5nOPeNMWPfJhda2Tb0Oi1vkBI=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-146-s3JNNHxKOo2PmIdQGR7loA-1; Wed,
 16 Dec 2026 11:17:35 +0000
X-MC-Unique: s3JNNHxKOo2PmIdQGR7loA-1
X-Mimecast-MFC-AGG-ID: s3JNNHxKOo2PmIdQGR7loA_1797419853
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E03C1180047F;
	Wed, 16 Dec 2026 11:17:32 +0000 (UTC)
Received: from [100.91.101.41] (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id DF79B1956086;
	Wed, 16 Dec 2026 11:17:28 +0000 (UTC)
Message-ID: <ef894bfd-0266-4d8d-ad86-9b349d081d6b@redhat.com>
Date: Wed, 16 Dec 2026 12:17:27 +0100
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
Subject: Re: [PATCH net-next v7 13/14] selftests: dpll: add concurrency stress
 tests
To: Petr Oros <poros@redhat.com>, netdev@vger.kernel.org
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Shuah Khan <shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
 Jani Nikula <jani.nikula@intel.com>,
 Vadim Fedorenko <vadim.fedorenko@linux.dev>,
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
 Jiri Pirko <jiri@resnulli.us>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261207120849.1074905-1-poros@redhat.com>
 <20261207120849.1074905-14-poros@redhat.com>
Content-Language: en-US
From: Ivan Vecera <ivecera@redhat.com>
Autocrypt: addr=ivecera@redhat.com; keydata=
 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
In-Reply-To: <20261207120849.1074905-14-poros@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

On 12/7/26 13:08, Petr Oros wrote:
> Extend the stress script with tests that register and unregister
> devices from several processes at once and that keep a number of
> devices with many pins live at the same time, checking that every one
> of them is visible on netlink with all its pins.
> 
> The workers run in subshells, so the parent cannot track the device a
> worker has in flight, and each worker removes it from its own exit
> trap instead. The parent reserves a range of clock IDs for every
> worker, so that the devices of a worker cannot collide with those of
> another worker or of the parent and whatever a killed worker left
> behind can be removed by name, at the end of the test and from the
> cleanup handler. A range in which a device of such a name exists
> already, left behind by an earlier run, is not handed to a worker, and
> a worker clears the name of the device of the parent it inherits, so
> that neither is removed with the devices of the worker. A worker that
> a signal interrupts exits with the status of the signal, inside a trap
> $? is the status of whatever ran last and the worker could pass for
> one that finished.
> 
> The cleanup handler stops the recorded workers together with the jobs
> of the shell, gives them a few seconds to run their exit traps before
> forcing the survivors, and goes on without a worker that does not die,
> since one stuck in the kernel would hang the teardown. bash reaps a
> worker as soon as it exits, so a recorded pid may have been handed out
> again by the time the handler runs, and it signals a pid after
> checking that it is still a child of the script, which leaves a reused
> pid to be signalled only between the check and the signal. A worker
> whose devices cannot all be removed is a failure and stays recorded
> for the handler. A helper that a worker stuck in the kernel runs, the
> mkdir of a device for one, can outlive the forced kill of the worker,
> and what it creates afterwards stays behind.
> 
> Deleting a device treats a part of it that is gone by the time its
> step runs as removed, so that a removal running concurrently with the
> one of a worker does not turn into a spurious failure. The workers
> inherit the open lock file of the library, so the lock is held until
> the script and every worker have exited.
> 
> Signed-off-by: Petr Oros <poros@redhat.com>
> ---
> v7:
> - no change of its own, the hunk of dpllsim_delete_device follows the
>    shape that function has since patch 2 and one hunk of the library has
>    the helper of patch 8 as its context
> 
> v6:
> - say in the comment of pid_running and in the commit message that the
>    check narrows the window of a reused pid to the moment between the
>    check and the signal, it cannot close it
> - regroup the commit message, the design of the workers and the
>    behaviour of the cleanup handler sat in one unbroken block
> - drop the Reviewed-by and the Acked-by, the comment and the commit
>    message changed since they were given
> 
> v5:
> - say in the commit message that what a stuck helper creates after the
>    forced kill stays behind, as the comment in the code does
> - do not hand a worker a clock-id range in which a device of this
>    name exists already, clear the inherited name of the device of the
>    parent in the worker, and keep a worker whose devices could not be
>    removed recorded and fail the test
> - ignore further signals in the TERM and INT handlers of the workers
>    as well, and remove the device in flight from the handlers, a signal
>    that came while a worker exited ended its exit trap
> - drop the reseeding of RANDOM in the workers, bash does that for a
>    subshell, and a sentence about the jobs builtin that does not hold
> - keep the name prefix of the stress devices in one place
> - say in a comment that the INT trap of a worker takes effect, bash
>    starts it with INT ignored but lets it trap the signal
> - report a failed pin dump of the many devices test once
> - say that the range allocator must not be called from a subshell
> - skip the concurrency and many devices tests when their counts are
>    not positive numbers, and the many devices test when
>    STRESS_PINS_PER_DEVICE is above 128
> - check the clock-ids of a worker against every device in the dpllsim
>    directory, by name and by clock-id, not only against the names of its
>    own devices
> - a device the many devices test fails to create and cannot remove is
>    tracked for the cleanup handler now, see patch 2
> - call the clock-id check of the library by its public name, see patch 2
> - move the range of a worker past every taken one as the allocator of
>    the library does for a clock-id, the test failed after three ranges
>    that devices of earlier runs held
> 
> v4:
> - signal a recorded pid only while it is still a running child of the
>    script, bash reaps finished workers on its own and the pid may have
>    been reused
> - rename the "maximum devices" test to "many devices" and check that
>    every device shows all its pins
> - say what happens to a helper of a worker that is stuck in the kernel
> - exit a signalled worker with the status of the signal, it could pass
>    for one that finished
> 
> v3:
> - follow the move of the selftests to
>    tools/testing/selftests/drivers/dpll
> 
> v2:
> - quote the failed and ret expansions (netdev CI shellcheck)
> 
> v6: https://lore.kernel.org/all/20261202153223.2725780-14-poros@redhat.com/
> v5: https://lore.kernel.org/all/20261125090522.3777494-14-poros@redhat.com/
> v4: https://lore.kernel.org/all/20261112130359.840795-14-poros@redhat.com/
> v3: https://lore.kernel.org/all/20261109093523.931201-14-poros@redhat.com/
> v2: https://lore.kernel.org/all/20261105151852.1844305-14-poros@redhat.com/
> v1: https://lore.kernel.org/all/20261103093910.596225-14-poros@redhat.com/
> ---
>   .../selftests/drivers/dpll/dpll_lib.sh        |  30 +-
>   .../selftests/drivers/dpll/dpll_stress.sh     | 290 +++++++++++++++++-
>   2 files changed, 311 insertions(+), 9 deletions(-)
Reviewed-by: Ivan Vecera <ivecera@redhat.com>

