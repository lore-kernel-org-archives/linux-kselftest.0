Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419826;
	b=jBxTJhSPMcalrBDtZjqXt8n4DjfRukSfjQzEsEkNrLKS37yFqYg8REBYRY18GLjD0jWK
	 pckxJmO6EtIELnJYvAR8sOcpVPmAAwUJtxYSUBJk9AmR9sV61MpcNaM0jUeCoYSmTX95T
	 rP4ug0wobsKqKWfEFyx25f/ks0aA+yIkoOuOMwXdeggiSahidqVrdoTIOd1EfHdQ6x/yN
	 VcCGmbK39P+UTkCqQi4aOtk33w2t4nnZuDxhsKmI6+KpjttRm7pa1GLyw01iuzi2los27
	 ngfbpOJgTF8cqAmGVrJlnLvBZhkuoEkb/t1fmrZ0cphPtPzkXF0rdjjThjF+BOdT6ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419826;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=hnMGvpOWEXaBIsiMVuL2+0AZ4OjnnJ9P2X0s0oeGMAo=;
	b=4FZAZ9caCuXCvWGnBNk7awtSk5xQWiCN5udB9aF+7ygC0J+q9VYeuoh0TtS3MLPEbhMo
	 3KCBFoW1JCzpXwQ5uh9BwnQr4wo4YfyAfJef6nEb+TDHY/xIRywWRs1Fj/N6qIzJtEoJj
	 5hGdDW4+8kOBaGUbxJXYo77Rnddv65UCzFml+ZaRh4iM/xJjArq8yAg2MpuJy1k+QL1fj
	 d/LXtwUqHKwf6JdcO8X6RsQDswCQOQ00OL3aHJ8dsFLpgDtvIAExc2omzE8XCSdjtAYap
	 p4RdaibLIenf1dV3hPL6ua9K/lIi2OS1wvKVmYv3Lv5p194jElGoCjcCgYVc2O2P5Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WWRUaIMk;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26428606A331
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 11:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26428606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WWRUaIMk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797419825;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=hnMGvpOWEXaBIsiMVuL2+0AZ4OjnnJ9P2X0s0oeGMAo=;
	b=WWRUaIMkT3tEIE+eOcinCrHNSC4fNdFJDEpUewHG26CKqb+PqBU3Mr9AbIbfZCVSRBm9q1
	AvxYjsoqJjWlUajAC9K1g5YTrgyiqb8OBcp5K24gn5ov24aNgQsv2DNss7IPIIZvtPK3qM
	q+G6ARCzBTuu1gjs6ZG7IdBTICpHibQ=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-628-cgE5dgwnPqCBZpypGObxxA-1; Wed,
 16 Dec 2026 11:17:01 +0000
X-MC-Unique: cgE5dgwnPqCBZpypGObxxA-1
X-Mimecast-MFC-AGG-ID: cgE5dgwnPqCBZpypGObxxA_1797419819
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 4A51819560A0;
	Wed, 16 Dec 2026 11:16:59 +0000 (UTC)
Received: from [100.91.101.41] (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id C29541956086;
	Wed, 16 Dec 2026 11:16:54 +0000 (UTC)
Message-ID: <27075554-5d61-49a5-b507-0217939c8812@redhat.com>
Date: Wed, 16 Dec 2026 12:16:53 +0100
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
Subject: Re: [PATCH net-next v7 12/14] selftests: dpll: add pin phase adjust
 test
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
 <20261207120849.1074905-13-poros@redhat.com>
Content-Language: en-US
From: Ivan Vecera <ivecera@redhat.com>
Autocrypt: addr=ivecera@redhat.com; keydata=
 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
In-Reply-To: <20261207120849.1074905-13-poros@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

On 12/7/26 13:08, Petr Oros wrote:
> Add a test that reads the phase adjustment range and granularity a pin
> advertises, picks another value, sets it, reads it back and restores the
> original value. On the device the script created that is the largest and
> the smallest multiple of the granularity inside the range. On a device
> provided by the user it is the value one granularity step away from the
> current one, the end of the range can be a large phase step there, 2.1
> ms on zl3073x. The test skips when the dpll tool lacks the phase-adjust
> keyword of pin set, and a negative value is passed behind the separator,
> the tool would take it for an option of its own. A pin that reports no
> phase adjustment, no range or a range too narrow to pick a different
> value is a skip on a device provided by the user and a failure on the
> device the script created, whose pins report a wide range.
> 
> The core refuses a value outside the advertised range and one that is
> not a multiple of the granularity a driver reports, the current value
> included, so a pin that sits at such a value could not be put back. The
> test bails out on either before it touches the pin. It then writes the
> current value back, which changes nothing and which the core refuses
> with EOPNOTSUPP for a driver without a setter, and defers the restore
> once that went through, so that an interrupted run restores the value
> too.
> 
> The granularity is only reported by drivers that have the core enforce
> one. A missing one on the device the script created is a failure there,
> its simulator reports one, and without it the step on hardware is 1 ns.
> A driver may refuse a value for a granularity of its own or for any
> other constraint the interface does not advertise. A refused set is
> therefore a skip on a device provided by the user, with the reason the
> tool reported, and a failure on the device the script created, whose
> simulator accepts every value its range and granularity allow. The test
> ends there, a value that was not set has nothing to read back.
> 
> Signed-off-by: Petr Oros <poros@redhat.com>
> ---
> v7:
> - no changes
> 
> v6:
> - check both ends of the phase adjust range on the device the script
>    created, the negative one included, keep the deferred restore armed
>    across them, a refused target must not disarm what the other one
>    changed, and leave an end that does not fit out instead of ending
>    the test there
> - report a missing phase adjust granularity on the created device as a
>    failure, its simulator reports one
> - pass the separator to the dpll tool before a negative phase adjust,
>    it would take the value for an option of its own
> - correct the comment on the rounding of the bounds, the truncation
>    already rounds the usual bounds inward, the explicit steps cover a
>    positive minimum and a negative maximum
> - drop the Reviewed-by and the Acked-by, the test changed since they
>    were given
> 
> v5:
> - on a device provided by the user step from the current phase adjust
>    by the granularity or by 1 ns, the end of the range is a phase step
>    of 2.1 ms on zl3073x
> - check that the pin is still spare before the test
> - write the current phase adjust back before the restore is deferred,
>    like the priority and the frequency tests do
> - name the reason the tool reported when the restore fails
> - report a value that cannot be read back as such, not as a wrong one
> - fail on the created device when the range is too narrow to pick
>    another value, a skip there would hide a regression of the simulator
> - skip the deferred restore once the test restored the phase adjust
>    itself, a refused repeat would fail the run
> - leave the deferred restore out when nothing was changed, and take a
>    refused restore of the test like the state test does, a skip when
>    nothing failed before it, the deferred one tries again
> - count the pin as changed from before the set of the new value, see
>    patch 6
> - the 2.1 ms of zl3073x in the description is S32_MAX ps, the end of
>    the phase adjust range the driver advertises
> 
> v4:
> - bail out when the current value lies outside the advertised range,
>    it could not be restored
> - tell a failed query from a pin without a phase adjust or a range and
>    log a deferred restore that fails
> 
> v3:
> - follow the move of the selftests to
>    tools/testing/selftests/drivers/dpll
> 
> v6: https://lore.kernel.org/all/20261202153223.2725780-13-poros@redhat.com/
> v5: https://lore.kernel.org/all/20261125090522.3777494-13-poros@redhat.com/
> v4: https://lore.kernel.org/all/20261112130359.840795-13-poros@redhat.com/
> v3: https://lore.kernel.org/all/20261109093523.931201-13-poros@redhat.com/
> v2: https://lore.kernel.org/all/20261105151852.1844305-13-poros@redhat.com/
> v1: https://lore.kernel.org/all/20261103093910.596225-13-poros@redhat.com/
> ---
>   .../selftests/drivers/dpll/dpll_features.sh   | 167 ++++++++++++++++++
>   .../selftests/drivers/dpll/dpll_lib.sh        |  16 ++
>   2 files changed, 183 insertions(+)

Reviewed-by: Ivan Vecera <ivecera@redhat.com>

