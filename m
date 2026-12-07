Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645396;
	b=ZdJOTChEDWJ4aLvU+JTOUyTI1BJgxgZC1d335HV5J07WU02bl7D06JVH0qdtEBIqoIas
	 CeyCGOWHuIGvkf5Ie5lZwws/47i/lGzDQ0dFMtLYOgiGblBzKk16NKlqSKnIA6/lhbZOZ
	 7JPLzl7ipTXgkI0BAoecTA+02k9Q6A6DNJEUju61tkG1W6agJlAQ9qa+f7ro9Btn5tIcm
	 ZWTIlMV3fEOLIZlnw1XgcPksyueHAmHnj28CLNi+DZ+OY4u69FvSjFSMFCwJRILjylHFA
	 N1WDoJ48i7jYMPRjYplaZRav+U0mfJuQ2ZzlLN0dNV5+GBE+N+eE+8J21L6N+pSPZqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645396;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=2lA/duUql0f6AStirhQg33mJaX0dQQGCFOEDCR9ABTc=;
	b=3MhAHX6fMLS4xrMMc5bBeIfNwJm5IZRur03PkFwihF1wzHhdsNReCFEiqyFS92gPCiZr
	 0Bo2FOJubsanpqZhXSY2/AoPJmBPmzxNkaKkilp1Q6d7dL0AILyHTax5KiVSuUlkAO4Qh
	 bik3QUQuMORmuoSfuARITBdjO4aVJSbfKyqRpBCsj8VHMPrtLu2yXZtD002iiEcfyEFCd
	 LFstxSRz4uzO8NLQzRofWUIjZ6HnMhJVh/6xjUcOUtjzen0yD4ElLpoNg+rNG8lrT+WN9
	 8P5QvDomscfYpRNGbQhyj5V1KUk3Vjriqq2y5dR2pMjCkzpNfdTeFeO37gD2yLH1wXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="gnbvVIt/";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D289606A31F
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 12:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D289606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gnbvVIt/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796645396;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2lA/duUql0f6AStirhQg33mJaX0dQQGCFOEDCR9ABTc=;
	b=gnbvVIt/m+y8oSsw3x6KaYnQk3Cac7+RomfAv55TmRC0iFNGvbB//VKxeNy5o4AuZ0Xni9
	filuVtCLr4RCFNeJy3e7gqK60ZjqcBqYAstZtfjgamDtWFywl0qkOjSN4iFh6qdIKe0wB7
	ShJM/OY+kc9ygxgu0H98QwjeAf5uSNw=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-664-MRqoekT2M4aRwVnrDhZsbQ-1; Mon,
 7 Dec 2026 12:09:50 +0000
X-MC-Unique: MRqoekT2M4aRwVnrDhZsbQ-1
X-Mimecast-MFC-AGG-ID: MRqoekT2M4aRwVnrDhZsbQ_1796645388
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 814B6180288A;
	Mon,  7 Dec 2026 12:09:48 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 17F4519560AF;
	Mon,  7 Dec 2026 12:09:43 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev@vger.kernel.org
Cc: Petr Oros <poros@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Jani Nikula <jani.nikula@intel.com>,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Ivan Vecera <ivecera@redhat.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v7 11/14] dpll: dpllsim: Add support to adjust phase
Date: Mon,  7 Dec 2026 13:08:46 +0100
Message-ID: <20261207120849.1074905-12-poros@redhat.com>
In-Reply-To: <20261207120849.1074905-1-poros@redhat.com>
References: <20261207120849.1074905-1-poros@redhat.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

Add support to get and set the phase adjustment of input and output
pins. The pins advertise a granularity of 100 ps and a symmetric range
whose ends are the largest multiples of the granularity that fit a
32-bit signed value, so that the advertised ends themselves are
settable, the core validates the requested value against both and the
driver stores it. The adjustment is reset to zero every time the device
goes live, so that repeated deploy cycles start from a known state. It
becomes the baseline of the simulated phase offset measurements once
those exist. The documentation of the simulator describes the range, the
granularity and the reset, and says that a pin state set over netlink is
not kept across a live transition either.

Signed-off-by: Petr Oros <poros@redhat.com>
---
v7:
- no changes

v6:
- drop the Reviewed-by and the Acked-by, the documentation and the
  comments changed since they were given

v5:
- describe the phase adjust range, its granularity and its reset in
  the documentation, and that a pin state set over netlink is not
  kept across a live transition either
- give the phase adjust its own comment in the pin structure, it
  starts from 0 and has no configured value
- split the documentation sentence on values set over netlink, only an
  input pin takes a state and neither the state nor a phase adjust has
  a configfs attribute

v6: https://lore.kernel.org/all/20261202153223.2725780-12-poros@redhat.com/
v5: https://lore.kernel.org/all/20261125090522.3777494-12-poros@redhat.com/
v4: https://lore.kernel.org/all/20261112130359.840795-12-poros@redhat.com/
v3: https://lore.kernel.org/all/20261109093523.931201-12-poros@redhat.com/
v2: https://lore.kernel.org/all/20261105151852.1844305-12-poros@redhat.com/
v1: https://lore.kernel.org/all/20261103093910.596225-12-poros@redhat.com/
---
 Documentation/driver-api/dpllsim.rst | 13 ++++++---
 drivers/dpll/dpllsim/dpll.c          | 40 ++++++++++++++++++++++++++++
 drivers/dpll/dpllsim/dpllsim.h       |  2 ++
 3 files changed, 51 insertions(+), 4 deletions(-)

diff --git a/Documentation/driver-api/dpllsim.rst b/Documentation/driver-api/dpllsim.rst
index fd38f4c2ea19f1..df67b7c49bf1aa 100644
--- a/Documentation/driver-api/dpllsim.rst
+++ b/Documentation/driver-api/dpllsim.rst
@@ -68,11 +68,16 @@ priority other than the default, and with ``ENOENT`` when a pin
 directory is being created or removed at the same time. An ``EINVAL``
 does not name the pin, the attributes of the pins show which one it is.
 
-Every live transition starts from the configured values. A frequency or
-a priority set over netlink while the instance is live is reported back
+Every live transition starts from the configured values, and every pin
+starts disconnected and with a phase adjust of 0. A frequency or a
+priority set over netlink while the instance is live is reported back
 over netlink, it is not written to the ``frequency`` or ``prio``
-attribute and is gone once the instance is taken down. The driver
-stores the priority, it does not select a reference by it.
+attribute and is gone once the instance is taken down. The same holds
+for the state of an input pin and for a phase adjust set over netlink,
+neither has an attribute. The driver stores the priority, it does not
+select a reference by it.
+Input and output pins accept a phase adjust in steps of 100 ps between
+-2147483600 and 2147483600 ps.
 
 Example
 =======
diff --git a/drivers/dpll/dpllsim/dpll.c b/drivers/dpll/dpllsim/dpll.c
index 8900f2042f5539..d960b4a1cbab1a 100644
--- a/drivers/dpll/dpllsim/dpll.c
+++ b/drivers/dpll/dpllsim/dpll.c
@@ -12,6 +12,11 @@
 
 #include "dpllsim.h"
 
+#define DPLLSIM_PHASE_ADJUST_GRAN		100	/* ps */
+/* Largest multiple of the granularity, so the range ends are settable */
+#define DPLLSIM_PHASE_ADJUST_MAX \
+	(S32_MAX - S32_MAX % DPLLSIM_PHASE_ADJUST_GRAN)
+
 static struct dpll_pin_frequency dpllsim_freq_1pps[] = {
 	DPLL_PIN_FREQUENCY_RANGE(1, 1),
 };
@@ -187,6 +192,33 @@ static int dpllsim_pin_prio_set(const struct dpll_pin *pin, void *pin_priv,
 	return 0;
 }
 
+static int dpllsim_pin_phase_adjust_get(const struct dpll_pin *pin,
+					void *pin_priv,
+					const struct dpll_device *dpll,
+					void *dpll_priv, s32 *phase_adjust,
+					struct netlink_ext_ack *extack)
+{
+	struct dpllsim_pin *sim_pin = pin_priv;
+
+	guard(mutex)(&sim_pin->dev->lock);
+	*phase_adjust = sim_pin->phase_adjust;
+	return 0;
+}
+
+static int dpllsim_pin_phase_adjust_set(const struct dpll_pin *pin,
+					void *pin_priv,
+					const struct dpll_device *dpll,
+					void *dpll_priv,
+					const s32 phase_adjust,
+					struct netlink_ext_ack *extack)
+{
+	struct dpllsim_pin *sim_pin = pin_priv;
+
+	guard(mutex)(&sim_pin->dev->lock);
+	sim_pin->phase_adjust = phase_adjust;
+	return 0;
+}
+
 static const struct dpll_pin_ops dpllsim_input_pin_ops = {
 	.frequency_get = dpllsim_pin_frequency_get,
 	.frequency_set = dpllsim_pin_frequency_set,
@@ -195,6 +227,8 @@ static const struct dpll_pin_ops dpllsim_input_pin_ops = {
 	.state_on_dpll_set = dpllsim_pin_state_set,
 	.prio_get = dpllsim_pin_prio_get,
 	.prio_set = dpllsim_pin_prio_set,
+	.phase_adjust_get = dpllsim_pin_phase_adjust_get,
+	.phase_adjust_set = dpllsim_pin_phase_adjust_set,
 };
 
 static const struct dpll_pin_ops dpllsim_output_pin_ops = {
@@ -202,6 +236,8 @@ static const struct dpll_pin_ops dpllsim_output_pin_ops = {
 	.frequency_set = dpllsim_pin_frequency_set,
 	.direction_get = dpllsim_pin_direction_get,
 	.state_on_dpll_get = dpllsim_pin_state_get,
+	.phase_adjust_get = dpllsim_pin_phase_adjust_get,
+	.phase_adjust_set = dpllsim_pin_phase_adjust_set,
 };
 
 static const struct dpll_pin_ops *
@@ -217,6 +253,9 @@ static void dpllsim_pin_props(struct dpllsim_pin *pin,
 {
 	prop->type = pin->type;
 	prop->board_label = config_item_name(&pin->item);
+	prop->phase_range.min = -DPLLSIM_PHASE_ADJUST_MAX;
+	prop->phase_range.max = DPLLSIM_PHASE_ADJUST_MAX;
+	prop->phase_gran = DPLLSIM_PHASE_ADJUST_GRAN;
 
 	switch (pin->type) {
 	case DPLL_PIN_TYPE_GNSS:
@@ -280,6 +319,7 @@ static void dpllsim_pin_reset(struct dpllsim_pin *pin)
 	pin->state = DPLL_PIN_STATE_DISCONNECTED;
 	pin->frequency = pin->cfg_frequency;
 	pin->prio = pin->cfg_prio;
+	pin->phase_adjust = 0;
 }
 
 /* Build sim->pins in registration order, the order the pins were created */
diff --git a/drivers/dpll/dpllsim/dpllsim.h b/drivers/dpll/dpllsim/dpllsim.h
index d72affd947397e..4511c5f39d5024 100644
--- a/drivers/dpll/dpllsim/dpllsim.h
+++ b/drivers/dpll/dpllsim/dpllsim.h
@@ -49,6 +49,8 @@ struct dpllsim_pin {
 	 */
 	u64 frequency;
 	u32 prio;
+	/* Starts from 0 at live=1, changed by the netlink setter */
+	s32 phase_adjust;
 };
 
 struct dpllsim_dev {
-- 
2.56.1

